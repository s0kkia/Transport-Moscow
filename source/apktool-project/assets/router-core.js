/* Единый мультимодальный роутер: метро + наземный транспорт + пешие переходы.
 * Браузер: window.TransitRouter, Node: module.exports.
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === 'object' && module.exports) module.exports = api;
  if (root) root.TransitRouter = api;
})(typeof window !== 'undefined' ? window : globalThis, function () {
  'use strict';

  var CONST = {
    WALK_M_PER_MIN: 80, WALK_PATH_FACTOR: 1.25,
    MAX_WALK_TRANSFER_M: 300, MAX_METRO_WALK_M: 400,
    ACCESS_RADIUS_M: 1600, DIRECT_WALK_MAX_M: 5000,
    SURFACE_ROAD_FACTOR: 1.25, SURFACE_SPEED_BUS: 290, SURFACE_SPEED_TRAM: 340,
    SURFACE_DWELL_MIN: 0.35, SURFACE_BOARD_WAIT_MIN: 4.0,
    METRO_SPEED_M_PER_MIN: 700, METRO_DWELL_MIN: 0.4, METRO_BOARD_WAIT_MIN: 2.5,
    SAME_STATION_WALK_MIN: 0.4, CELL_DEG: 0.0025, MAX_SERVICES: 1024,
    LINE_LOADS: { '1': .9, '2': .95, '3': .75, '4': .6, '4А': .55, '5': .88, '6': .8,
      '7': 1, '8': .65, '8А': .58, '9': .78, '10': .72, '11': .7, '12': .4, '15': .48, '16': .35 }
  };

  function haversine(a, b) {
    var R = 6371000, la1 = a[0] * Math.PI / 180, la2 = b[0] * Math.PI / 180;
    var dLat = (b[0] - a[0]) * Math.PI / 180, dLon = (b[1] - a[1]) * Math.PI / 180;
    var sLat = Math.sin(dLat / 2), sLon = Math.sin(dLon / 2);
    var h = sLat * sLat + Math.cos(la1) * Math.cos(la2) * sLon * sLon;
    return 2 * R * Math.asin(Math.min(1, Math.sqrt(h)));
  }
  function walkMinutes(m) { return m * CONST.WALK_PATH_FACTOR / CONST.WALK_M_PER_MIN; }
  function cellKey(lat, lon) { return Math.floor(lat / CONST.CELL_DEG) + '|' + Math.floor(lon / CONST.CELL_DEG); }
  function appendCoord(arr, p) {
    if (!p || !isFinite(p[0]) || !isFinite(p[1])) return;
    var last = arr[arr.length - 1];
    if (last && Math.abs(last[0] - p[0]) < 1e-8 && Math.abs(last[1] - p[1]) < 1e-8) return;
    arr.push([p[0], p[1]]);
  }
  function normName(s) { return String(s == null ? '' : s).trim().toLowerCase().replace(/ё/g, 'е').replace(/\s+/g, ' '); }
  function speedForType(t) {
    t = String(t || '').toLowerCase();
    return (t.indexOf('tram') >= 0 || t.indexOf('трам') >= 0) ? CONST.SURFACE_SPEED_TRAM : CONST.SURFACE_SPEED_BUS;
  }
  function decodePolyline(str) {
    if (!str) return [];
    var out = [], i = 0, lat = 0, lng = 0, n = str.length;
    while (i < n) {
      var sh = 0, res = 0, b = 0;
      do { b = str.charCodeAt(i++) - 63; res |= (b & 31) << sh; sh += 5; } while (b >= 32 && i < n);
      lat += (res & 1) ? ~(res >> 1) : (res >> 1);
      sh = 0; res = 0;
      do { b = str.charCodeAt(i++) - 63; res |= (b & 31) << sh; sh += 5; } while (b >= 32 && i < n);
      lng += (res & 1) ? ~(res >> 1) : (res >> 1);
      out.push([lat * 1e-6, lng * 1e-6]);
    }
    return out;
  }
  function Heap() { this.a = []; }
  Heap.prototype.push = function (d, key) {
    var a = this.a, i = a.length; a.push({ d: d, key: key });
    while (i > 0) { var p = (i - 1) >> 1; if (a[p].d <= a[i].d) break; var t = a[p]; a[p] = a[i]; a[i] = t; i = p; }
  };
  Heap.prototype.pop = function () {
    var a = this.a; if (!a.length) return null;
    var top = a[0], last = a.pop();
    if (a.length) {
      a[0] = last; var i = 0, n = a.length;
      for (;;) {
        var l = i * 2 + 1, r = l + 1, m = i;
        if (l < n && a[l].d < a[m].d) m = l;
        if (r < n && a[r].d < a[m].d) m = r;
        if (m === i) break;
        var t = a[i]; a[i] = a[m]; a[m] = t; i = m;
      }
    }
    return top;
  };
  function gridAdd(grid, key, value) {
    var arr = grid.get(key); if (!arr) { arr = []; grid.set(key, arr); } arr.push(value);
  }
  function nearbyCells(grid, lat, lon, radiusM) {
    var dLat = radiusM / 111320 + CONST.CELL_DEG;
    var dLon = radiusM / (111320 * Math.max(.2, Math.cos(lat * Math.PI / 180))) + CONST.CELL_DEG;
    var la0 = Math.floor((lat - dLat) / CONST.CELL_DEG), la1 = Math.floor((lat + dLat) / CONST.CELL_DEG);
    var lo0 = Math.floor((lon - dLon) / CONST.CELL_DEG), lo1 = Math.floor((lon + dLon) / CONST.CELL_DEG);
    var out = [];
    for (var la = la0; la <= la1; la++) for (var lo = lo0; lo <= lo1; lo++) {
      var arr = grid.get(la + '|' + lo); if (arr) for (var k = 0; k < arr.length; k++) out.push(arr[k]);
    }
    return out;
  }

  function buildMetroProfile(line) {
    var pts = [], segs = (line && line.segs) || [];
    for (var si = 0; si < segs.length; si++) {
      var seg = segs[si] || [];
      for (var pi = 0; pi < seg.length; pi++) {
        var p = seg[pi];
        if (p && isFinite(p[0]) && isFinite(p[1])) appendCoord(pts, [Number(p[1]), Number(p[0])]);
      }
    }
    if (pts.length < 2) return null;
    var cum = [0];
    for (var i = 1; i < pts.length; i++) cum.push(cum[i - 1] + haversine(pts[i - 1], pts[i]));
    var total = cum[cum.length - 1];
    if (!(total > 0)) return null;
    var closed = pts.length > 2 && haversine(pts[0], pts[pts.length - 1]) < 1;
    var stationDist = {};
    (line.stops || []).forEach(function (st) {
      var lat = Number(st.y), lon = Number(st.x), cos = Math.cos(lat * Math.PI / 180), best = null;
      for (var j = 0; j < pts.length - 1; j++) {
        var a = pts[j], b = pts[j + 1];
        var ax = a[1] * cos, ay = a[0], bx = b[1] * cos, by = b[0], px = lon * cos, py = lat;
        var dx = bx - ax, dy = by - ay, l2 = dx * dx + dy * dy;
        var t = l2 > 1e-18 ? ((px - ax) * dx + (py - ay) * dy) / l2 : 0;
        if (t < 0) t = 0; else if (t > 1) t = 1;
        var qx = ax + dx * t, qy = ay + dy * t, d2 = (px - qx) * (px - qx) + (py - qy) * (py - qy);
        if (!best || d2 < best.d2) best = { d2: d2, dist: cum[j] + (cum[j + 1] - cum[j]) * t };
      }
      if (best) stationDist[normName(st.n)] = best.dist;
    });
    return { pts: pts, cum: cum, total: total, closed: closed, stationDist: stationDist };
  }
  function metroPointAt(prof, dist) {
    if (prof.closed) dist = ((dist % prof.total) + prof.total) % prof.total;
    else if (dist < 0) dist = 0; else if (dist > prof.total) dist = prof.total;
    var lo = 0, hi = prof.cum.length - 1;
    while (lo + 1 < hi) {
      var mid = (lo + hi) >> 1;
      if (prof.cum[mid] <= dist) lo = mid; else hi = mid;
    }
    var span = prof.cum[hi] - prof.cum[lo], t = span > 0 ? (dist - prof.cum[lo]) / span : 0;
    var a = prof.pts[lo], b = prof.pts[hi];
    return [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t];
  }
  function sliceMetroLine(lineInfo, fromName, toName) {
    var prof = lineInfo && lineInfo.profile;
    if (!prof) return null;
    var d0 = prof.stationDist[normName(fromName)], d1 = prof.stationDist[normName(toName)];
    if (d0 == null || d1 == null) return null;
    var delta = d1 - d0;
    if (prof.closed) {
      if (delta > prof.total / 2) delta -= prof.total;
      else if (delta < -prof.total / 2) delta += prof.total;
    }
    if (Math.abs(delta) < 1e-6) return [metroPointAt(prof, d0)];
    var s = d0, e = d0 + delta, mid = [], sh0 = prof.closed ? -1 : 0, sh1 = prof.closed ? 1 : 0;
    for (var sh = sh0; sh <= sh1; sh++) {
      for (var i = 0; i < prof.pts.length; i++) {
        var cd = prof.cum[i] + sh * prof.total;
        if (delta > 0 ? (cd > s + 1e-6 && cd < e - 1e-6) : (cd < s - 1e-6 && cd > e + 1e-6)) {
          mid.push({ d: cd, p: prof.pts[i] });
        }
      }
    }
    mid.sort(function (a, b) { return delta > 0 ? a.d - b.d : b.d - a.d; });
    var out = [];
    appendCoord(out, metroPointAt(prof, d0));
    for (var m = 0; m < mid.length; m++) appendCoord(out, mid[m].p);
    appendCoord(out, metroPointAt(prof, e));
    return out;
  }

  /* ---------- построение сети ---------- */
  function createNetwork(data) {
    if (!data || !Array.isArray(data.stops) || !data.metro || !data.surface) {
      throw new Error('TransitRouter: нужны stops, metro и surface');
    }
    var stopsRaw = data.stops, metro = data.metro, surface = data.surface;
    var expectedBase = surface.stats && surface.stats.baseStops;
    if (expectedBase && stopsRaw.length !== expectedBase) {
      throw new Error('TransitRouter: остановок ' + stopsRaw.length + ', а граф собран для ' + expectedBase);
    }
    var routes = surface.routes || [], paths = surface.paths || [], lineList = metro.lines || [];
    if (routes.length + lineList.length + 1 >= CONST.MAX_SERVICES) throw new Error('TransitRouter: слишком много маршрутов');

    var extras = surface.extraStops || [], baseCount = stopsRaw.length;
    var stopCount = baseCount + extras.length, stopId = new Array(stopCount), stopName = new Array(stopCount);
    var sLat = new Float64Array(stopCount), sLon = new Float64Array(stopCount), i;
    var take = function (idx, arr) {
      stopId[idx] = arr[0]; stopName[idx] = arr[1]; sLat[idx] = Number(arr[2]); sLon[idx] = Number(arr[3]);
    };
    for (i = 0; i < baseCount; i++) take(i, stopsRaw[i]);
    for (i = 0; i < extras.length; i++) take(baseCount + i, extras[i]);
    var stopGrid = new Map();
    for (i = 0; i < stopCount; i++) gridAdd(stopGrid, cellKey(sLat[i], sLon[i]), i);

    // ----- метро -----
    var linesById = {};
    lineList.forEach(function (l, li) {
      linesById[l.id] = { id: l.id, name: l.name, color: l.color, stops: l.stops || [], index: li, profile: buildMetroProfile(l) };
    });
    var stationByName = {}, stationNodes = {}, metroNodeByKey = new Map(), metroNodes = [], metroAdj = [];
    (metro.stations || []).forEach(function (st) {
      stationByName[st.n] = { name: st.n, lat: Number(st.y), lon: Number(st.x), lines: (st.l || []).slice() };
    });
    var worldBase = stopCount;
    function lineService(li) { return routes.length + 1 + li; }
    function mEdge(node, e) {
      var k = node - worldBase;
      while (metroAdj.length <= k) metroAdj.push([]);
      metroAdj[k].push(e);
    }
    function ensureNode(stationName, lineId, lineSt) {
      var key = normName(stationName) + '@' + lineId;
      if (metroNodeByKey.has(key)) return metroNodeByKey.get(key);
      if (!stationByName[stationName]) {
        stationByName[stationName] = { name: stationName, lat: Number(lineSt.y), lon: Number(lineSt.x), lines: [] };
      }
      var st = stationByName[stationName], node = worldBase + metroNodes.length;
      metroNodeByKey.set(key, node);
      metroNodes.push({ node: node, station: stationName, lineId: lineId, lat: st.lat, lon: st.lon, line: linesById[lineId] });
      (stationNodes[stationName] || (stationNodes[stationName] = [])).push(node);
      return node;
    }
    lineList.forEach(function (line, lineIdx) {
      var load = CONST.LINE_LOADS[line.id] != null ? CONST.LINE_LOADS[line.id] : .5;
      var svc = lineService(lineIdx), prev = null, list = line.stops || [];
      for (var k = 0; k < list.length; k++) {
        var st = list[k], node = ensureNode(st.n, line.id, st);
        if (prev && prev.node !== node) {
          var dist = haversine([prev.st.y, prev.st.x], [st.y, st.x]);
          if (dist > 0) {
            var t = dist / CONST.METRO_SPEED_M_PER_MIN + CONST.METRO_DWELL_MIN;
            t += t * .35 * load * .5;
            mEdge(prev.node, { to: node, kind: 'metro', time: t, serviceId: svc, lineId: line.id,
              fromStation: prev.st.n, toStation: st.n, distance: dist });
            mEdge(node, { to: prev.node, kind: 'metro', time: t, serviceId: svc, lineId: line.id,
              fromStation: st.n, toStation: prev.st.n, distance: dist });
          }
        }
        prev = { node: node, st: st };
      }
    });

    // переходы на одной станции
    Object.keys(stationNodes).forEach(function (name) {
      var nodes = stationNodes[name], st = stationByName[name];
      for (var a = 0; a < nodes.length; a++) for (var b = 0; b < nodes.length; b++) {
        if (a === b) continue;
        mEdge(nodes[a], { to: nodes[b], kind: 'walk', subtype: 'transfer', time: CONST.SAME_STATION_WALK_MIN,
          distance: 0, from: [st.lat, st.lon], toCoord: [st.lat, st.lon] });
      }
    });

    // пешие переходы между разными станциями (<= 400 м)
    var stationList = Object.keys(stationByName).map(function (k) { return stationByName[k]; });
    var stationGrid = new Map();
    stationList.forEach(function (st, idx) { gridAdd(stationGrid, cellKey(st.lat, st.lon), idx); });
    stationList.forEach(function (sa) {
      var nodesA = stationNodes[sa.name] || [];
      if (!nodesA.length) return;
      var near = nearbyCells(stationGrid, sa.lat, sa.lon, CONST.MAX_METRO_WALK_M + 30), seen = {};
      for (var k = 0; k < near.length; k++) {
        var sb = stationList[near[k]], nm = normName(sb.name);
        if (sb.name === sa.name || seen[nm]) continue;
        seen[nm] = true;
        var d = haversine([sa.lat, sa.lon], [sb.lat, sb.lon]);
        if (d > CONST.MAX_METRO_WALK_M) continue;
        var nodesB = stationNodes[sb.name] || [], t = walkMinutes(d);
        for (var a = 0; a < nodesA.length; a++) for (var b = 0; b < nodesB.length; b++) {
          mEdge(nodesA[a], { to: nodesB[b], kind: 'walk', subtype: 'stationwalk', time: t, distance: d,
            from: [sa.lat, sa.lon], toCoord: [sb.lat, sb.lon] });
        }
      }
    });

    // ----- наземный транспорт -----
    var surfAdj = new Array(stopCount);
    for (i = 0; i < stopCount; i++) surfAdj[i] = [];
    for (var pi = 0; pi < paths.length; pi++) {
      var path = paths[pi], route = routes[path.r], seq = path.s || [];
      if (!route || seq.length < 2) continue;
      var speed = speedForType(route.t), svc = path.r + 1;
      for (var k = 1; k < seq.length; k++) {
        var a = seq[k - 1], b = seq[k];
        if (a === b || a == null || b == null || a < 0 || b < 0 || a >= stopCount || b >= stopCount) continue;
        var dm = haversine([sLat[a], sLon[a]], [sLat[b], sLon[b]]);
        if (!isFinite(dm) || dm <= 0) continue;
        var road = dm * CONST.SURFACE_ROAD_FACTOR;
        surfAdj[a].push({ to: b, kind: 'surface', time: road / speed + CONST.SURFACE_DWELL_MIN, serviceId: svc,
          routeIdx: path.r, pathIdx: pi, posA: k - 1, posB: k, fromStop: a, toStop: b, distance: road });
      }
    }

    // ----- пешие связи остановок и метро (ленивый кэш) -----
    var walkCache = new Map(), crossCache = new Map();
    function surfaceWalkEdges(idx) {
      if (walkCache.has(idx)) return walkCache.get(idx);
      var lat = sLat[idx], lon = sLon[idx], stops = [], metroOut = [], seenSt = {};
      var near = nearbyCells(stopGrid, lat, lon, CONST.MAX_WALK_TRANSFER_M + 30);
      for (var k = 0; k < near.length; k++) {
        var j = near[k]; if (j === idx) continue;
        var d = haversine([lat, lon], [sLat[j], sLon[j]]);
        if (d > CONST.MAX_WALK_TRANSFER_M) continue;
        stops.push({ to: j, kind: 'walk', subtype: 'stopwalk', time: walkMinutes(d), distance: d,
          from: [lat, lon], toCoord: [sLat[j], sLon[j]] });
      }
      var nm = nearbyCells(stationGrid, lat, lon, CONST.MAX_METRO_WALK_M + 30);
      for (var q = 0; q < nm.length; q++) {
        var st = stationList[nm[q]], key = normName(st.name);
        if (seenSt[key]) continue; seenSt[key] = true;
        var dm = haversine([lat, lon], [st.lat, st.lon]);
        if (dm > CONST.MAX_METRO_WALK_M) continue;
        var nodes = stationNodes[st.name] || [];
        for (var a = 0; a < nodes.length; a++) metroOut.push({ to: nodes[a], kind: 'walk', subtype: 'toMetro',
          time: walkMinutes(dm), distance: dm, from: [lat, lon], toCoord: [st.lat, st.lon] });
      }
      var val = { stops: stops, metro: metroOut }; walkCache.set(idx, val); return val;
    }
    function metroToStopEdges(stationName) {
      if (crossCache.has(stationName)) return crossCache.get(stationName);
      var st = stationByName[stationName], res = [];
      if (st) {
        var near = nearbyCells(stopGrid, st.lat, st.lon, CONST.MAX_METRO_WALK_M + 30), seen = {};
        for (var k = 0; k < near.length; k++) {
          var j = near[k]; if (seen[j]) continue; seen[j] = true;
          var d = haversine([st.lat, st.lon], [sLat[j], sLon[j]]);
          if (d > CONST.MAX_METRO_WALK_M) continue;
          res.push({ to: j, kind: 'walk', subtype: 'fromMetro', time: walkMinutes(d), distance: d,
            from: [st.lat, st.lon], toCoord: [sLat[j], sLon[j]] });
        }
      }
      crossCache.set(stationName, res); return res;
    }

    // ----- геометрия наземных путей -----
    var geomCache = new Map(), stopPolyCache = new Map();
    function pathGeom(pathIdx) {
      if (geomCache.has(pathIdx)) return geomCache.get(pathIdx);
      var p = paths[pathIdx], pts = p && p.g ? decodePolyline(p.g) : [];
      geomCache.set(pathIdx, pts); return pts;
    }
    function projectOnSegment(pts, k, lat, lon) {
      var a = pts[k], b = pts[k + 1], cos = Math.cos(lat * Math.PI / 180);
      var ax = a[1] * cos, ay = a[0], bx = b[1] * cos, by = b[0], px = lon * cos, py = lat;
      var dx = bx - ax, dy = by - ay, l2 = dx * dx + dy * dy;
      var t = l2 > 1e-18 ? ((px - ax) * dx + (py - ay) * dy) / l2 : 0;
      if (t < 0) t = 0; else if (t > 1) t = 1;
      var qx = ax + dx * t, qy = ay + dy * t;
      return { seg: k, t: t, d: (px - qx) * (px - qx) + (py - qy) * (py - qy),
        lat: a[0] + (b[0] - a[0]) * t, lon: a[1] + (b[1] - a[1]) * t };
    }
    function pathStopPositions(pathIdx) {
      if (stopPolyCache.has(pathIdx)) return stopPolyCache.get(pathIdx);
      var pts = pathGeom(pathIdx), seq = (paths[pathIdx] && paths[pathIdx].s) || [], arr = [];
      if (pts.length < 2 || !seq.length) { stopPolyCache.set(pathIdx, arr); return arr; }
      var segs = pts.length - 1, INF = Infinity, all = [], parents = [], prevCost, prevT, k, j;
      for (k = 0; k < seq.length; k++) {
        var si = seq[k], cand = new Array(segs), cost = new Array(segs), par = new Array(segs);
        for (j = 0; j < segs; j++) cand[j] = projectOnSegment(pts, j, sLat[si], sLon[si]);
        if (k === 0) {
          for (j = 0; j < segs; j++) { cost[j] = cand[j].d; par[j] = -1; }
        } else {
          var prefCost = new Array(segs), prefIdx = new Array(segs), best = INF, bestIdx = -1;
          for (j = 0; j < segs; j++) {
            if (prevCost[j] < best) { best = prevCost[j]; bestIdx = j; }
            prefCost[j] = best; prefIdx[j] = bestIdx;
          }
          for (j = 0; j < segs; j++) {
            var bc = INF, bi = -1;
            if (j > 0 && prefCost[j - 1] < bc) { bc = prefCost[j - 1]; bi = prefIdx[j - 1]; }
            if (prevCost[j] < INF && prevT[j] <= cand[j].t + 1e-9 && prevCost[j] < bc) { bc = prevCost[j]; bi = j; }
            cost[j] = bi >= 0 ? bc + cand[j].d : INF;
            par[j] = bi;
          }
        }
        all.push(cand); parents.push(par); prevCost = cost;
        prevT = new Array(segs); for (j = 0; j < segs; j++) prevT[j] = cand[j].t;
      }
      var end = 0;
      for (j = 1; j < segs; j++) if (prevCost[j] < prevCost[end]) end = j;
      if (!isFinite(prevCost[end])) {
        var minSeg = 0;
        for (k = 0; k < seq.length; k++) {
          var s2 = seq[k], bestP = null;
          for (j = minSeg; j < segs; j++) {
            var pj = projectOnSegment(pts, j, sLat[s2], sLon[s2]);
            if (!bestP || pj.d < bestP.d - 1e-18) bestP = pj;
          }
          arr.push(bestP); minSeg = bestP.seg;
        }
        stopPolyCache.set(pathIdx, arr); return arr;
      }
      arr = new Array(seq.length);
      var pos = end;
      for (k = seq.length - 1; k >= 0; k--) {
        arr[k] = all[k][pos];
        if (k > 0) pos = parents[k][pos];
      }
      stopPolyCache.set(pathIdx, arr); return arr;
    }
    function slicePathCoords(pathIdx, posA, posB) {
      var pts = pathGeom(pathIdx), out = [];
      if (pts.length >= 2 && posA != null && posB != null) {
        var pp = pathStopPositions(pathIdx), a = pp[posA], b = pp[posB];
        if (a && b) {
          appendCoord(out, [a.lat, a.lon]);
          var fwd = a.seg < b.seg || (a.seg === b.seg && a.t <= b.t);
          if (fwd) {
            for (var k = a.seg + 1; k <= b.seg; k++) appendCoord(out, pts[k]);
          } else {
            for (var r = a.seg; r >= b.seg + 1; r--) appendCoord(out, pts[r]);
          }
          appendCoord(out, [b.lat, b.lon]);
          return out;
        }
      }
      if (posA != null && posB != null) {
        var seq = (paths[pathIdx] && paths[pathIdx].s) || [], ia = seq[posA], ib = seq[posB];
        if (ia != null && ib != null) out = [[sLat[ia], sLon[ia]], [sLat[ib], sLon[ib]]];
      }
      return out;
    }

    return { constants: CONST, routes: routes, paths: paths, linesById: linesById, stationByName: stationByName,
      stationNodes: stationNodes, metroAdj: metroAdj, metroNodes: metroNodes, worldBase: worldBase,
      stopCount: stopCount, stopId: stopId, stopName: stopName, sLat: sLat, sLon: sLon, surfAdj: surfAdj,
      surfaceWalkEdges: surfaceWalkEdges, metroToStopEdges: metroToStopEdges, slicePathCoords: slicePathCoords,
      sliceMetroLine: sliceMetroLine };
  }

  function pointOf(p) {
    var lat, lon;
    if (Array.isArray(p)) { lat = Number(p[0]); lon = Number(p[1]); }
    else if (p && typeof p === 'object') { lat = Number(p.lat != null ? p.lat : p.y); lon = Number(p.lon != null ? p.lon : p.x); }
    if (!isFinite(lat) || !isFinite(lon) || lat < -90 || lat > 90 || lon < -180 || lon > 180) {
      throw new Error('TransitRouter: некорректные координаты');
    }
    return [lat, lon];
  }
  function nodeCoords(net, node) {
    if (node < net.worldBase) return [net.sLat[node], net.sLon[node]];
    var m = net.metroNodes[node - net.worldBase];
    return [m.lat, m.lon];
  }

  function findRoute(net, origin, destination, options) {
    if (!net || !net.surfAdj) throw new Error('TransitRouter: сначала вызовите createNetwork');
    var C = net.constants, MAXS = C.MAX_SERVICES, opts = options || {};
    var start = pointOf(origin), goal = pointOf(destination);
    var accessR = opts.accessRadiusM != null ? opts.accessRadiusM : C.ACCESS_RADIUS_M;
    var directMax = opts.directWalkMaxM != null ? opts.directWalkMaxM : C.DIRECT_WALK_MAX_M;
    var d0 = haversine(start, goal), directAllowed = d0 <= directMax;
    var bestGoal = directAllowed ? walkMinutes(d0) : Infinity;
    var bestEnd = directAllowed ? { direct: true, walkTime: walkMinutes(d0), distance: d0 } : null;
    var dist = new Map(), prev = new Map(), heap = new Heap();
    var destAccess = new Map(), i, d;

    // доступ к финишу от остановок и станций
    for (i = 0; i < net.stopCount; i++) {
      d = haversine(goal, [net.sLat[i], net.sLon[i]]);
      if (d <= accessR) destAccess.set(i, { walkTime: walkMinutes(d), distance: d });
    }
    for (i = 0; i < net.metroNodes.length; i++) {
      var m = net.metroNodes[i]; d = haversine(goal, [m.lat, m.lon]);
      if (d <= accessR) destAccess.set(m.node, { walkTime: walkMinutes(d), distance: d });
    }

    function relax(to, svc, nd, edge, fromKey, wait) {
      var key = to * MAXS + svc, old = dist.get(key);
      if (old === undefined || nd < old - 1e-9) {
        dist.set(key, nd);
        prev.set(key, { p: fromKey, e: edge, wait: wait || 0 });
        heap.push(nd, key);
      }
    }
    function relaxEdge(edge, curSvc, curD, curKey) {
      if (edge.kind === 'walk') {
        relax(edge.to, 0, curD + edge.time, edge, curKey, 0);
      } else {
        var wait = curSvc === edge.serviceId ? 0
          : (edge.kind === 'surface' ? C.SURFACE_BOARD_WAIT_MIN : C.METRO_BOARD_WAIT_MIN);
        relax(edge.to, edge.serviceId, curD + edge.time + wait, edge, curKey, wait);
      }
    }
    function addStart(node, lat, lon) {
      var dd = haversine(start, [lat, lon]);
      if (dd > accessR) return;
      var tt = walkMinutes(dd), key = node * MAXS;
      if (dist.has(key) && dist.get(key) <= tt) return;
      dist.set(key, tt);
      prev.set(key, { p: null, e: { kind: 'walk', subtype: 'access', from: start.slice(), toCoord: [lat, lon], time: tt, distance: dd }, wait: 0 });
      heap.push(tt, key);
    }
    for (i = 0; i < net.stopCount; i++) addStart(i, net.sLat[i], net.sLon[i]);
    for (i = 0; i < net.metroNodes.length; i++) { var mm = net.metroNodes[i]; addStart(mm.node, mm.lat, mm.lon); }

    var popped = 0;
    while (heap.a.length) {
      var top = heap.pop(), curD = top.d, curKey = top.key;
      if (curD > dist.get(curKey) + 1e-9) continue;
      if (curD >= bestGoal - 1e-9) break;
      popped++;
      var node = Math.floor(curKey / MAXS), curSvc = curKey % MAXS;
      var da = destAccess.get(node);
      if (da) {
        var cand = curD + da.walkTime;
        if (cand < bestGoal - 1e-9) {
          bestGoal = cand;
          bestEnd = { direct: false, key: curKey, node: node, walk: da };
        }
        if (curD >= bestGoal - 1e-9) continue;
      }
      var edges, j, w;
      if (node < net.worldBase) {
        edges = net.surfAdj[node] || [];
        for (j = 0; j < edges.length; j++) relaxEdge(edges[j], curSvc, curD, curKey);
        w = net.surfaceWalkEdges(node);
        for (j = 0; j < w.stops.length; j++) relax(w.stops[j].to, 0, curD + w.stops[j].time, w.stops[j], curKey, 0);
        for (j = 0; j < w.metro.length; j++) relax(w.metro[j].to, 0, curD + w.metro[j].time, w.metro[j], curKey, 0);
      } else {
        var mi = node - net.worldBase, mNode = net.metroNodes[mi];
        edges = net.metroAdj[mi] || [];
        for (j = 0; j < edges.length; j++) relaxEdge(edges[j], curSvc, curD, curKey);
        w = net.metroToStopEdges(mNode.station);
        for (j = 0; j < w.length; j++) relax(w[j].to, 0, curD + w[j].time, w[j], curKey, 0);
      }
    }

    if (!bestEnd) return null;
    var legs = [];
    if (bestEnd.direct) {
      legs.push({ kind: 'walk', subtype: 'direct', from: start.slice(), to: goal.slice(),
        coords: [start.slice(), goal.slice()], time: bestEnd.walkTime, distance: bestEnd.distance });
    } else {
      var chain = [], cur = bestEnd.key;
      for (var guard = 0; guard < 200000; guard++) {
        var rec = prev.get(cur);
        if (!rec) break;
        chain.push(rec);
        if (rec.p == null) break;
        cur = rec.p;
      }
      chain.reverse();
      var pending = null;
      var flushWalk = function () { if (pending) { legs.push(pending); pending = null; } };
      for (var ci = 0; ci < chain.length; ci++) {
        var item = chain[ci], e = item.e, wt = item.wait || 0;
        if (e.kind === 'walk') {
          if (!pending) {
            pending = { kind: 'walk', subtype: e.subtype, from: e.from.slice(), to: e.toCoord.slice(),
              coords: [e.from.slice(), e.toCoord.slice()], time: e.time, distance: e.distance };
          } else {
            var lp = pending.coords[pending.coords.length - 1];
            if (!lp || Math.abs(lp[0] - e.toCoord[0]) > 1e-9 || Math.abs(lp[1] - e.toCoord[1]) > 1e-9) pending.coords.push(e.toCoord.slice());
            pending.to = e.toCoord.slice(); pending.time += e.time; pending.distance += e.distance;
          }
          continue;
        }
        flushWalk();
        var lastLeg = legs[legs.length - 1];
        if (e.kind === 'surface') {
          if (lastLeg && lastLeg.kind === 'surface' && lastLeg.routeIdx === e.routeIdx && lastLeg.toStop === e.fromStop) {
            lastLeg.edges.push(e); lastLeg.toStop = e.toStop; lastLeg.time += e.time + wt;
            lastLeg.rideTime += e.time; lastLeg.waitTime += wt; lastLeg.distance += e.distance || 0;
          } else {
            legs.push({ kind: 'surface', routeIdx: e.routeIdx, serviceId: e.serviceId, edges: [e],
              fromStop: e.fromStop, toStop: e.toStop, time: e.time + wt, rideTime: e.time, waitTime: wt,
              distance: e.distance || 0 });
          }
        } else if (e.kind === 'metro') {
          if (lastLeg && lastLeg.kind === 'metro' && lastLeg.lineId === e.lineId && lastLeg.toStation === e.fromStation) {
            lastLeg.edges.push(e); lastLeg.toStation = e.toStation; lastLeg.time += e.time + wt;
            lastLeg.rideTime += e.time; lastLeg.waitTime += wt; lastLeg.distance += e.distance || 0;
          } else {
            legs.push({ kind: 'metro', lineId: e.lineId, serviceId: e.serviceId, edges: [e],
              fromStation: e.fromStation, toStation: e.toStation, time: e.time + wt, rideTime: e.time,
              waitTime: wt, distance: e.distance || 0 });
          }
        }
      }
      flushWalk();
      var dstCoord = nodeCoords(net, bestEnd.node), dstWalk = bestEnd.walk;
      legs.push({ kind: 'walk', subtype: 'dest', from: dstCoord.slice(), to: goal.slice(),
        coords: [dstCoord.slice(), goal.slice()], time: dstWalk.walkTime, distance: dstWalk.distance });
    }

    for (var li = 0; li < legs.length; li++) {
      var leg = legs[li];
      if (leg.kind === 'walk') {
        leg.waitTime = 0; leg.rideTime = 0; leg.time = leg.time || 0; leg.distance = leg.distance || 0;
        leg.minutes = leg.time > 0 ? Math.max(1, Math.round(leg.time)) : 0;
        continue;
      }
      if (leg.kind === 'surface') {
        var route = net.routes[leg.routeIdx] || {}, stopIdx = [], coords = [], k, q, ed, seg, pt;
        for (k = 0; k < leg.edges.length; k++) {
          ed = leg.edges[k];
          if (!stopIdx.length || stopIdx[stopIdx.length - 1] !== ed.fromStop) stopIdx.push(ed.fromStop);
          if (stopIdx[stopIdx.length - 1] !== ed.toStop) stopIdx.push(ed.toStop);
          appendCoord(coords, [net.sLat[ed.fromStop], net.sLon[ed.fromStop]]);
          seg = net.slicePathCoords(ed.pathIdx, ed.posA, ed.posB) || [];
          for (q = 0; q < seg.length; q++) appendCoord(coords, seg[q]);
          appendCoord(coords, [net.sLat[ed.toStop], net.sLon[ed.toStop]]);
        }
        if (!coords.length) for (k = 0; k < stopIdx.length; k++) coords.push([net.sLat[stopIdx[k]], net.sLon[stopIdx[k]]]);
        leg.route = { id: route.id, n: route.n, t: route.t, c: route.c, nm: route.nm };
        leg.mode = route.t; leg.color = route.c || '#e11d48'; leg.name = route.n || 'Маршрут';
        leg.stops = stopIdx.map(function (si) {
          return { id: net.stopId[si], name: net.stopName[si], lat: net.sLat[si], lon: net.sLon[si] };
        });
        leg.fromStop = leg.stops[0]; leg.toStop = leg.stops[leg.stops.length - 1];
        leg.coords = coords; leg.from = coords[0] || null; leg.to = coords[coords.length - 1] || null;
        leg.time = leg.rideTime + leg.waitTime; leg.minutes = Math.max(1, Math.round(leg.time));
        delete leg.edges;
        continue;
      }
      var stationNames = [], ms, me;
      for (ms = 0; ms < leg.edges.length; ms++) {
        me = leg.edges[ms];
        if (!stationNames.length || stationNames[stationNames.length - 1] !== me.fromStation) stationNames.push(me.fromStation);
        if (stationNames[stationNames.length - 1] !== me.toStation) stationNames.push(me.toStation);
      }
      leg.stations = stationNames.map(function (name) {
        var st = net.stationByName[name] || {};
        return { name: name, lat: st.lat, lon: st.lon };
      });
      var line = net.linesById[leg.lineId] || {};
      leg.coords = [];
      for (ms = 0; ms + 1 < leg.stations.length; ms++) {
        var sa = leg.stations[ms], sb = leg.stations[ms + 1];
        if (!isFinite(sa.lat) || !isFinite(sa.lon) || !isFinite(sb.lat) || !isFinite(sb.lon)) continue;
        var segPts = net.sliceMetroLine(line, sa.name, sb.name);
        if (segPts && segPts.length >= 2) {
          for (var sp = 0; sp < segPts.length; sp++) appendCoord(leg.coords, segPts[sp]);
        } else {
          appendCoord(leg.coords, [sa.lat, sa.lon]); appendCoord(leg.coords, [sb.lat, sb.lon]);
        }
      }
      if (!leg.coords.length) {
        for (ms = 0; ms < leg.stations.length; ms++) {
          var stn = leg.stations[ms];
          if (isFinite(stn.lat) && isFinite(stn.lon)) appendCoord(leg.coords, [stn.lat, stn.lon]);
        }
      }
      var firstSt = leg.stations[0], lastSt = leg.stations[leg.stations.length - 1];
      if (leg.coords.length && firstSt && isFinite(firstSt.lat) && isFinite(firstSt.lon)) leg.coords[0] = [firstSt.lat, firstSt.lon];
      if (leg.coords.length && lastSt && isFinite(lastSt.lat) && isFinite(lastSt.lon)) leg.coords[leg.coords.length - 1] = [lastSt.lat, lastSt.lon];
      leg.line = { id: line.id || leg.lineId, name: line.name || leg.lineId, color: line.color || '#64748b' };
      leg.name = leg.line.name; leg.color = leg.line.color; leg.mode = 'metro';
      leg.fromStation = leg.stations[0]; leg.toStation = leg.stations[leg.stations.length - 1];
      leg.from = leg.coords[0] || null; leg.to = leg.coords[leg.coords.length - 1] || null;
      leg.time = leg.rideTime + leg.waitTime; leg.minutes = Math.max(1, Math.round(leg.time));
      delete leg.edges;
    }

    var total = 0, waitT = 0, rideT = 0, walkT = 0, walkM = 0, transit = 0;
    for (var fi = 0; fi < legs.length; fi++) {
      var fl = legs[fi]; total += fl.time || 0;
      if (fl.kind === 'walk') { walkT += fl.time || 0; walkM += fl.distance || 0; }
      else { transit++; waitT += fl.waitTime || 0; rideT += fl.rideTime || 0; }
    }
    return {
      from: start, to: goal, legs: legs,
      minutes: total > 0 ? Math.max(1, Math.round(total)) : 0,
      timeMinutes: total, walkMinutes: walkT, walkMeters: Math.round(walkM),
      waitMinutes: waitT, rideMinutes: rideT,
      transfers: transit > 0 ? transit - 1 : 0,
      transitLegs: transit, direct: transit === 0, states: popped
    };
  }

  return { CONSTANTS: CONST, haversine: haversine, walkMinutes: walkMinutes,
    createNetwork: createNetwork, findRoute: findRoute, version: '1.0.0' };
});
