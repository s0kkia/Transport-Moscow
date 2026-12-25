#!/usr/bin/env python3
"""Сборка графа наземного транспорта Москвы для офлайн-маршрутизации.

Источники:
  - stops.json (список остановок, уже используется приложением);
  - api.moscowapp.mos.ru/v8.2/stop_v2/{id} — какие маршруты ходят через остановку;
  - api.moscowapp.mos.ru/v8.2/route_v3/{id} — трассы (полилинии) и порядок остановок.

Результат: assets/data/surface-graph.js (window.SURFACE_GRAPH) и компактный JSON.
Скрипт идемпотентный: ответы API кэшируются в tools/cache/.
"""
import argparse
import concurrent.futures
import json
import math
import pathlib
import sys
import time
import urllib.error
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
TOOLS = ROOT / "tools"
CACHE = TOOLS / "cache"
STOPS_JSON = TOOLS / "stops.json"
ROUTE_MAP_JSON = TOOLS / "route_map.json"
OUT_JSON = ROOT / "source/apktool-project/assets/data/surface-graph.json"
OUT_JS = ROOT / "source/apktool-project/assets/data/surface-graph.js"

API = "https://api.moscowapp.mos.ru/v8.2"
UA = "Mozilla/5.0 (MoscowTransitGraphBuilder/1.0)"
HTTP_TIMEOUT = 15
RETRIES = 4
WORKERS = 12


def load_json(path, default=None):
    try:
        return json.loads(pathlib.Path(path).read_text(encoding="utf-8"))
    except Exception:
        return default


def save_json(path, data):
    pathlib.Path(path).parent.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(str(path) + ".tmp")
    tmp.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    tmp.replace(path)


def http_get_json(url, cache_path=None):
    if cache_path and cache_path.exists():
        cached = load_json(cache_path)
        if cached is not None:
            return cached
    last_err = None
    for attempt in range(RETRIES):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "application/json"})
            with urllib.request.urlopen(req, timeout=HTTP_TIMEOUT) as r:
                data = json.loads(r.read().decode("utf-8"))
            if cache_path:
                save_json(cache_path, data)
            return data
        except urllib.error.HTTPError as e:
            last_err = "HTTP %s" % e.code
            if e.code == 404:
                break
        except Exception as e:  # сеть, таймаут, DNS
            last_err = str(e)
        time.sleep(0.4 * (attempt + 1))
    if cache_path and cache_path.exists():
        return load_json(cache_path)
    raise RuntimeError("%s: %s" % (url, last_err))


def fetch_stop(stop_id):
    return http_get_json(API + "/stop_v2/" + stop_id, CACHE / "stops" / (stop_id + ".json"))


def fetch_route(route_id):
    return http_get_json(API + "/route_v3/" + route_id, CACHE / "routes" / (route_id + ".json"))


def decode_polyline(enc):
    # Google Encoded Polyline Algorithm; на выходе [[lat, lon], ...]
    if not enc:
        return []
    out, i, lat, lon = [], 0, 0, 0
    n = len(enc)
    while i < n:
        shift = result = 0
        while True:
            if i >= n:
                return out
            b = ord(enc[i]) - 63
            i += 1
            result |= (b & 0x1F) << shift
            shift += 5
            if b < 0x20:
                break
        lat += ~(result >> 1) if (result & 1) else (result >> 1)
        shift = result = 0
        while True:
            if i >= n:
                return out
            b = ord(enc[i]) - 63
            i += 1
            result |= (b & 0x1F) << shift
            shift += 5
            if b < 0x20:
                break
        lon += ~(result >> 1) if (result & 1) else (result >> 1)
        out.append([lat * 1e-6, lon * 1e-6])
    return out


def encode_polyline(pts):
    out = []
    prev_lat = prev_lon = 0
    for lat, lon in pts:
        ilat, ilon = int(round(lat * 1e6)), int(round(lon * 1e6))
        for value, prev in ((ilat - prev_lat, "lat"), (ilon - prev_lon, "lon")):
            v = ~(value << 1) if value < 0 else (value << 1)
            while v >= 0x20:
                out.append(chr((0x20 | (v & 0x1F)) + 63))
                v >>= 5
            out.append(chr(v + 63))
        prev_lat, prev_lon = ilat, ilon
    return "".join(out)


def haversine_m(a, b):
    R = 6371000.0
    la1, la2 = math.radians(a[0]), math.radians(b[0])
    dla = math.radians(b[0] - a[0])
    dlo = math.radians(b[1] - a[1])
    h = math.sin(dla / 2) ** 2 + math.cos(la1) * math.cos(la2) * math.sin(dlo / 2) ** 2
    return 2 * R * math.asin(min(1.0, math.sqrt(h)))


def simplify_dp(points, tolerance_m):
    """Ramer-Douglas-Peucker по широте/долготе с метрикой в метрах."""
    if len(points) <= 2:
        return points
    # локальная проекция: x = lon * cos(lat), y = lat (в метрах)
    lat0 = sum(p[0] for p in points) / len(points)
    k = math.cos(math.radians(lat0)) * 111320.0

    def xy(p):
        return (p[1] * k, p[0] * 110540.0)

    pts = [xy(p) for p in points]

    def seg_dist(p, a, b):
        ax, ay = a
        bx, by = b
        px, py = p
        dx, dy = bx - ax, by - ay
        if dx == 0 and dy == 0:
            return math.hypot(px - ax, py - ay)
        t = max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
        return math.hypot(px - (ax + t * dx), py - (ay + t * dy))

    keep = [False] * len(points)
    keep[0] = keep[-1] = True
    stack = [(0, len(points) - 1)]
    while stack:
        i0, i1 = stack.pop()
        if i1 <= i0 + 1:
            continue
        best_d, best_i = -1.0, i0
        for i in range(i0 + 1, i1):
            d = seg_dist(pts[i], pts[i0], pts[i1])
            if d > best_d:
                best_d, best_i = d, i
        if best_d > tolerance_m:
            keep[best_i] = True
            stack.append((i0, best_i))
            stack.append((best_i, i1))
    return [p for p, kp in zip(points, keep) if kp]


def norm_text(s):
    return " ".join(str(s or "").strip().lower().replace("ё", "е").split())


def build_route_map(stops):
    pairs = {}
    for s in stops:
        for pair in (s[4] or []):
            rid, num = str(pair[0]), str(pair[1])
            pairs.setdefault((rid, num), []).append(s[0])
    print("маршрутных пар (rid, номер):", len(pairs))

    cached_map = load_json(ROUTE_MAP_JSON, default={})
    resolved = cached_map.get("routes", {}) if isinstance(cached_map, dict) else {}

    def resolve_pair(item):
        (rid, num), stop_ids = item
        key = rid + "|" + num
        if key in resolved and resolved[key]:
            return key, resolved[key], None
        tried = 0
        last_err = None
        # равномерно выбираем до 6 остановок
        cand = stop_ids[:3] + stop_ids[len(stop_ids) // 2:len(stop_ids) // 2 + 1] + stop_ids[-2:]
        seen = set()
        for sid in cand:
            if sid in seen:
                continue
            seen.add(sid)
            tried += 1
            try:
                d = fetch_stop(sid)
            except Exception as e:
                last_err = str(e)
                continue
            found = []
            for rp in (d.get("routePath") or []):
                if norm_text(rp.get("number")) == norm_text(num):
                    rid_uuid = rp.get("id")
                    if rid_uuid:
                        found.append({
                            "id": rid_uuid,
                            "number": rp.get("number") or num,
                            "type": rp.get("type") or "",
                            "color": rp.get("color") or "#94a3b8",
                            "electrobus": bool(rp.get("electrobus")),
                            "name": rp.get("name") or "",
                            "rid": rid,
                        })
            if found:
                return key, found, None
        return key, [], last_err or ("не найдено за %d остановок" % tried)

    items = list(pairs.items())
    errors = []
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=WORKERS) as ex:
        fut = {ex.submit(resolve_pair, it): it[0] for it in items}
        for f in concurrent.futures.as_completed(fut):
            key, found, err = f.result()
            done += 1
            if found:
                resolved[key] = found
            else:
                errors.append((fut[f], err))
            if done % 100 == 0:
                print("  stop_v2: %d/%d, ошибок: %d" % (done, len(items), len(errors)))

    save_json(ROUTE_MAP_JSON, {"routes": resolved, "errors": errors})
    print("сопоставлено пар:", len(resolved), "не найдено:", len(errors))
    for e in errors[:15]:
        print("  ошибка:", e)
    return resolved


def collect_routes(resolved):
    routes = {}
    for items in resolved.values():
        for it in items:
            routes[it["id"]] = {
                "id": it["id"],
                "number": it["number"],
                "type": it["type"],
                "color": it["color"],
                "electrobus": bool(it["electrobus"]),
                "name": it.get("name") or "",
                "rid": it.get("rid", ""),
            }
    return routes


def fetch_all_routes(routes):
    data = {}
    errors = []
    route_list = list(routes.values())

    def work(r):
        try:
            d = fetch_route(r["id"])
            if not isinstance(d, dict) or not isinstance(d.get("directions"), list):
                return r["id"], None, "нет directions"
            return r["id"], d, None
        except Exception as e:
            return r["id"], None, str(e)

    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=WORKERS) as ex:
        for rid, d, err in ex.map(work, route_list):
            done += 1
            if d:
                data[rid] = d
            else:
                errors.append((rid, err))
            if done % 100 == 0:
                print("  route_v3: %d/%d, ошибок: %d" % (done, len(route_list), len(errors)))
    print("получено маршрутов:", len(data), "ошибок:", len(errors))
    for e in errors[:15]:
        print("  ошибка:", e)
    return data


def build_graph(stops, routes_meta, routes_data):
    id_to_idx = {}
    base_stops = []
    for i, s in enumerate(stops):
        id_to_idx[s[0]] = i
        base_stops.append([s[0], s[1], float(s[2]), float(s[3])])
    extra = []

    def stop_index(st):
        sid = st.get("id")
        if not sid:
            return None
        if sid in id_to_idx:
            return id_to_idx[sid]
        lat, lon = st.get("lat"), st.get("lon")
        if lat is None or lon is None:
            return None
        idx = len(base_stops) + len(extra)
        id_to_idx[sid] = idx
        extra.append([sid, st.get("name") or "", float(lat), float(lon)])
        return idx

    route_arr = []
    route_index = {}
    paths = []
    used_stop_ids = set()
    skipped_paths = 0
    total_poly_pts = 0
    out_poly_pts = 0
    type_counts = {}

    # Сначала маршруты с данными, затем "сироты" (для полноты)
    ordered_ids = sorted(routes_data.keys(), key=lambda rid: (norm_text(routes_data[rid].get("number")), rid))
    for rid in ordered_ids:
        d = routes_data[rid]
        meta = routes_meta.get(rid) or {}
        rtype = (d.get("type") or meta.get("type") or "").lower()
        number = d.get("number") or meta.get("number") or "?"
        if not number:
            continue
        type_counts[rtype] = type_counts.get(rtype, 0) + 1
        # наземные виды: bus, tram, electrobus; остальные (метро/жд и пр.) пропускаем
        if rtype and any(x in rtype for x in ("metro", "train", "rail", "mcd")):
            continue
        r_idx = len(route_arr)
        route_index[rid] = r_idx
        route_arr.append({
            "id": rid,
            "n": str(number),
            "t": rtype or "bus",
            "c": d.get("color") or meta.get("color") or "#38bdf8",
            "e": bool(d.get("electrobus") or meta.get("electrobus")),
            "nm": d.get("name") or meta.get("name") or "",
        })
        for di, direction in enumerate(d.get("directions") or []):
            for pp in (direction.get("routePaths") or []):
                sts_raw = pp.get("stops") or []
                if len(sts_raw) < 2:
                    continue
                seq = []
                coords = []
                ok = True
                for st in sts_raw:
                    idx = stop_index(st)
                    if idx is None:
                        ok = False
                        break
                    s_coord = base_stops[idx] if idx < len(base_stops) else extra[idx - len(base_stops)]
                    lat, lon = s_coord[2], s_coord[3]
                    if not (-90 <= lat <= 90 and -180 <= lon <= 180):
                        ok = False
                        break
                    # убираем подряд идущие дубли одного и того же stop id
                    if seq and seq[-1] == idx:
                        continue
                    seq.append(idx)
                    coords.append((lat, lon))
                if not ok or len(seq) < 2:
                    skipped_paths += 1
                    continue
                poly = decode_polyline(pp.get("encodedPolyline") or "")
                total_poly_pts += len(poly)
                if len(poly) >= 2:
                    simp = simplify_dp(poly, 30.0)
                    simp = [[round(p[0], 5), round(p[1], 5)] for p in simp]
                    out_poly_pts += len(simp)
                    enc = encode_polyline(simp)
                else:
                    enc = ""
                used_stop_ids.update(seq)
                paths.append({
                    "r": r_idx,
                    "d": di,
                    "p": pp.get("id") or "",
                    "s": seq,
                    "g": enc,
                })

    graph = {
        "v": 1,
        "extraStops": extra,
        "routes": route_arr,
        "paths": paths,
        "stats": {
            "baseStops": len(base_stops),
            "extraStops": len(extra),
            "routes": len(route_arr),
            "paths": len(paths),
            "skippedPaths": skipped_paths,
            "polyPointsRaw": total_poly_pts,
            "polyPointsSimplified": out_poly_pts,
            "types": type_counts,
        },
    }
    return graph


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--rebuild-graph-only", action="store_true", help="пересобрать граф из кэша, не ходить в сеть")
    args = ap.parse_args()
    CACHE.mkdir(parents=True, exist_ok=True)
    stops = load_json(STOPS_JSON)
    if not isinstance(stops, list) or not stops:
        sys.exit("Нет tools/stops.json")
    print("остановок в базе:", len(stops))

    if args.rebuild_graph_only:
        rm = load_json(ROUTE_MAP_JSON, default={})
        resolved = rm.get("routes", {}) if isinstance(rm, dict) else {}
    else:
        resolved = build_route_map(stops)
    routes_meta = collect_routes(resolved)
    print("уникальных маршрутов (UUID):", len(routes_meta))

    if args.rebuild_graph_only:
        routes_data = {}
        for rid in routes_meta:
            c = load_json(CACHE / "routes" / (rid + ".json"))
            if isinstance(c, dict):
                routes_data[rid] = c
        print("маршрутов из кэша:", len(routes_data))
    else:
        routes_data = fetch_all_routes(routes_meta)

    # маршруты без данных route_v3 не попадут в граф
    graph = build_graph(stops, routes_meta, routes_data)
    save_json(OUT_JSON, graph)
    js = "window.SURFACE_GRAPH = " + json.dumps(graph, ensure_ascii=False, separators=(",", ":")) + ";\n"
    OUT_JS.write_text(js, encoding="utf-8")
    st = graph["stats"]
    print("ГОТОВО:")
    print("  маршрутов:", st["routes"], "путей:", st["paths"], "типы:", st["types"])
    print("  остановок: базовых", st["baseStops"], "+ дополнительных", st["extraStops"])
    print("  пропущено путей:", st["skippedPaths"])
    print("  точек полилиний: было", st["polyPointsRaw"], "стало", st["polyPointsSimplified"])
    print("  размер surface-graph.js: %.2f МБ" % (OUT_JS.stat().st_size / 1048576.0))


if __name__ == "__main__":
    main()
