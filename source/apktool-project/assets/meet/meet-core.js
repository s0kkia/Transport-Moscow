/* Ядро алгоритма «Место встречи!» — без зависимостей от DOM. */
(function (root) {
  'use strict';

  var LINE_LOADS = {
    '1': 0.90, '2': 0.95, '3': 0.75, '4': 0.60, '4А': 0.55,
    '5': 0.88, '6': 0.80, '7': 1.00, '8': 0.65, '8А': 0.58,
    '9': 0.78, '10': 0.72, '11': 0.70, '12': 0.40, '15': 0.48, '16': 0.35
  };

  var SPEED_M_PER_MIN = 700;          // средняя скорость с учётом остановок
  var DWELL_MIN = 0.4;                // стоянка на промежуточной станции
  var CROWD_K = 0.35;                 // вклад загрузки линии в обобщённое время
  var TRANSFER_WAIT_MIN = 1.8;        // среднее ожидание поезда при переходе
  var SAME_STATION_WALK_M = 150;      // переход внутри одного узла
  var WALK_M_PER_MIN = 80;            // скорость пешего перехода
  var WALK_PATH_FACTOR = 1.2;         // извилистость перехода
  var MAX_WALK_TRANSFER_M = 400;      // максимальная длина пешего перехода
  var TRANSFER_MINUTES_IN_SCORE = 3.5;

  var WEIGHTS = { avg: 0.38, worst: 0.30, spread: 0.14, transfers: 0.10, crowd: 0.08, hub: 1.0 };
  var HUB_BONUS = { 1: 0, 2: 0.75, 3: 1.4 };

  function normalizeName(s) {
    return String(s == null ? '' : s).trim().toLowerCase()
      .replace(/ё/g, 'е').replace(/\s+/g, ' ');
  }

  function haversineM(lat1, lon1, lat2, lon2) {
    var R = 6371000;
    var la1 = lat1 * Math.PI / 180, la2 = lat2 * Math.PI / 180;
    var dla = (lat2 - lat1) * Math.PI / 180;
    var dlo = (lon2 - lon1) * Math.PI / 180;
    var h = Math.sin(dla / 2) * Math.sin(dla / 2) +
      Math.cos(la1) * Math.cos(la2) * Math.sin(dlo / 2) * Math.sin(dlo / 2);
    return 2 * R * Math.asin(Math.min(1, Math.sqrt(h)));
  }

  function clamp(v, lo, hi) {
    return Math.max(lo, Math.min(hi, v));
  }

  function Heap() { this.a = []; }
  Heap.prototype.push = function (item) {
    var a = this.a, i = a.length;
    a.push(item);
    while (i > 0) {
      var p = (i - 1) >> 1;
      if (a[p].d <= a[i].d) break;
      var tmp = a[p]; a[p] = a[i]; a[i] = tmp; i = p;
    }
  };
  Heap.prototype.pop = function () {
    var a = this.a;
    if (!a.length) return null;
    var top = a[0], last = a.pop();
    if (a.length) {
      a[0] = last;
      var i = 0, n = a.length;
      while (true) {
        var l = i * 2 + 1, r = l + 1, m = i;
        if (l < n && a[l].d < a[m].d) m = l;
        if (r < n && a[r].d < a[m].d) m = r;
        if (m === i) break;
        var tmp = a[i]; a[i] = a[m]; a[m] = tmp; i = m;
      }
    }
    return top;
  };
  Heap.prototype.size = function () { return this.a.length; };

  function buildNetwork(data) {
    if (!data || !Array.isArray(data.lines) || !Array.isArray(data.stations)) {
      throw new Error('Нет данных схемы метро');
    }
    var linesById = {};
    data.lines.forEach(function (l) { linesById[l.id] = l; });
    var lineOrder = data.lines.map(function (l) { return l.id; });

    var nodes = [], nodeId = {};
    var stationByName = {};
    data.stations.forEach(function (s) {
      var lines = Array.isArray(s.l) ? s.l : [];
      stationByName[s.n] = {
        name: s.n, x: s.x, y: s.y, lines: lines,
        lineInfo: lines.map(function (id) {
          var l = linesById[id] || {};
          return { id: id, name: l.name || id, color: l.color || '#64748b', load: LINE_LOADS[id] || 0.5 };
        })
      };
      lines.forEach(function (lid) {
        var key = s.n + '\u0001' + lid;
        nodeId[key] = nodes.length;
        nodes.push({ index: nodes.length, station: s.n, line: lid, x: s.x, y: s.y });
      });
    });

    var nameByNorm = {};
    Object.keys(stationByName).forEach(function (name) {
      var norm = normalizeName(name);
      if (!nameByNorm[norm]) nameByNorm[norm] = name;
    });
    var stationList = Object.keys(stationByName).map(function (k) { return stationByName[k]; });

    var adj = nodes.map(function () { return []; });
    function addEdge(a, b, time, crowd, transfers, kind, line, dist) {
      adj[a].push({ to: b, time: time, crowd: crowd, transfers: transfers, kind: kind, line: line || null, dist: dist || 0 });
      adj[b].push({ to: a, time: time, crowd: crowd, transfers: transfers, kind: kind, line: line || null, dist: dist || 0 });
    }
    function nid(station, line) { return nodeId[station + '\u0001' + line]; }

    /* Рёбра движения по линиям */
    data.lines.forEach(function (line) {
      var lid = line.id;
      var load = LINE_LOADS[lid] || 0.5;
      var stops = Array.isArray(line.stops) ? line.stops : [];
      for (var i = 0; i + 1 < stops.length; i++) {
        var a = stops[i], b = stops[i + 1];
        var aId = nid(a.n, lid), bId = nid(b.n, lid);
        if (aId == null || bId == null) continue;
        var dist = haversineM(a.y, a.x, b.y, b.x);
        var t = dist / SPEED_M_PER_MIN + DWELL_MIN;
        addEdge(aId, bId, t, t * CROWD_K * load, 0, 'ride', lid, dist);
      }
    });

    /* Переходы внутри одного узла */
    var byStation = {};
    nodes.forEach(function (n) {
      (byStation[n.station] || (byStation[n.station] = [])).push(n.index);
    });
    Object.keys(byStation).forEach(function (name) {
      var ids = byStation[name];
      for (var i = 0; i < ids.length; i++) {
        for (var j = i + 1; j < ids.length; j++) {
          var a = nodes[ids[i]], b = nodes[ids[j]];
          if (a.line === b.line) continue;
          var t = SAME_STATION_WALK_M / WALK_M_PER_MIN + TRANSFER_WAIT_MIN;
          addEdge(a.index, b.index, t, 0, 1, 'transfer', null, SAME_STATION_WALK_M);
        }
      }
    });

    /* Пешие переходы между соседними станциями */
    var stations = data.stations;
    for (var i = 0; i < stations.length; i++) {
      for (var j = i + 1; j < stations.length; j++) {
        var sa = stations[i], sb = stations[j];
        if (sa.n === sb.n) continue;
        var d = haversineM(sa.y, sa.x, sb.y, sb.x);
        if (d > MAX_WALK_TRANSFER_M) continue;
        var t2 = d * WALK_PATH_FACTOR / WALK_M_PER_MIN + TRANSFER_WAIT_MIN;
        (sa.l || []).forEach(function (la) {
          (sb.l || []).forEach(function (lb) {
            if (la === lb) return;
            var aId = nid(sa.n, la), bId = nid(sb.n, lb);
            if (aId == null || bId == null) return;
            addEdge(aId, bId, t2, 0, 1, 'walktransfer', null, d);
          });
        });
      }
    }

    var edgeCount = adj.reduce(function (sum, a) { return sum + a.length; }, 0) / 2;
    return {
      raw: data, linesById: linesById, lineOrder: lineOrder,
      nodes: nodes, nodeId: nodeId, adj: adj,
      stationByName: stationByName, stationList: stationList,
      nameByNorm: nameByNorm, byStation: byStation,
      edgeCount: edgeCount
    };
  }

  function resolveStation(network, text) {
    var norm = normalizeName(text);
    return network.nameByNorm[norm] || null;
  }

  function stationSuggestions(network, query, limit) {
    var q = normalizeName(query);
    if (!q) return [];
    var lim = limit || 8;
    var starts = [], contains = [];
    network.stationList.forEach(function (s) {
      var n = normalizeName(s.name);
      var idx = n.indexOf(q);
      if (idx === 0) starts.push(s);
      else if (idx > 0) contains.push(s);
    });
    starts.sort(function (a, b) { return a.name.localeCompare(b.name, 'ru'); });
    contains.sort(function (a, b) { return a.name.localeCompare(b.name, 'ru'); });
    return starts.concat(contains).slice(0, lim);
  }

  function dijkstra(network, originName) {
    var nodes = network.nodes, adj = network.adj;
    var sourceNodes = network.byStation[originName];
    if (!sourceNodes || !sourceNodes.length) throw new Error('Станция не найдена: ' + originName);
    var N = nodes.length;
    var INF = 1e18;
    var dist = new Array(N), trs = new Array(N), prev = new Array(N);
    for (var i = 0; i < N; i++) { dist[i] = INF; trs[i] = 1e9; prev[i] = null; }
    var heap = new Heap();
    for (var k = 0; k < sourceNodes.length; k++) {
      var s = sourceNodes[k];
      dist[s] = 0; trs[s] = 0;
      heap.push({ d: 0, node: s });
    }
    while (heap.size()) {
      var top = heap.pop();
      var u = top.node;
      if (top.d > dist[u] + 1e-9) continue;
      var edges = adj[u];
      for (var e = 0; e < edges.length; e++) {
        var edge = edges[e];
        var v = edge.to;
        var nd = dist[u] + edge.time + edge.crowd;
        var nt = trs[u] + edge.transfers;
        if (nd < dist[v] - 1e-9 || (Math.abs(nd - dist[v]) <= 1e-9 && nt < trs[v])) {
          dist[v] = nd; trs[v] = nt;
          prev[v] = { node: u, edge: edge };
          heap.push({ d: nd, node: v });
        }
      }
    }

    function pathInfo(nodeIndex) {
      var steps = [], cur = nodeIndex;
      while (prev[cur]) {
        var p = prev[cur];
        steps.push({
          edge: p.edge,
          from: nodes[p.node].station,
          to: nodes[cur].station
        });
        cur = p.node;
      }
      steps.reverse();
      var legs = [];
      var time = 0, crowd = 0, transfers = 0, rideTime = 0, loadWeighted = 0;
      steps.forEach(function (step) {
        var ed = step.edge;
        time += ed.time; crowd += ed.crowd; transfers += ed.transfers;
        if (ed.kind === 'ride') {
          rideTime += ed.time;
          loadWeighted += ed.time * (LINE_LOADS[ed.line] || 0.5);
          var last = legs.length ? legs[legs.length - 1] : null;
          if (last && last.kind === 'ride' && last.line === ed.line && last.to === step.from) {
            last.to = step.to; last.time += ed.time; last.crowd += ed.crowd;
          } else {
            legs.push({ kind: 'ride', line: ed.line, from: step.from, to: step.to, time: ed.time, crowd: ed.crowd });
          }
        } else {
          var lastLeg = legs.length ? legs[legs.length - 1] : null;
          legs.push({
            kind: ed.kind, from: step.from, to: step.to,
            time: ed.time, crowd: 0, dist: ed.dist
          });
        }
      });
      var lines = [];
      legs.forEach(function (leg) {
        if (leg.kind === 'ride') lines.push(leg.line);
      });
      return {
        time: time, crowd: crowd, transfers: transfers, lines: lines, legs: legs,
        rideTime: rideTime, avgLoad: rideTime > 0 ? loadWeighted / rideTime : 0
      };
    }

    var best = {};
    network.stationList.forEach(function (st) {
      var ids = network.byStation[st.name];
      var bestNode = -1, bestD = INF, bestT = 1e9;
      for (var j = 0; j < ids.length; j++) {
        var id = ids[j];
        if (dist[id] < bestD - 1e-9 || (Math.abs(dist[id] - bestD) <= 1e-9 && trs[id] < bestT)) {
          bestD = dist[id]; bestT = trs[id]; bestNode = id;
        }
      }
      if (bestNode < 0 || bestD >= INF / 2) return;
      var info = pathInfo(bestNode);
      best[st.name] = {
        station: st.name,
        gen: bestD,
        time: info.time,
        crowd: info.crowd,
        transfers: info.transfers,
        lines: info.lines,
        legs: info.legs,
        rideTime: info.rideTime,
        avgLoad: info.avgLoad,
        arrivalLine: nodes[bestNode].line
      };
    });
    return best;
  }

  function fmtTransfers(v) {
    if (v < 0.05) return 'без пересадок';
    if (v < 1.05) return Math.round(v) + ' пересадка';
    if (v < 2.05) return Math.round(v) + ' пересадки';
    return Math.round(v) + ' пересадок';
  }

  function explain(row) {
    var avgTime = row.avgTime, spread = row.spread, tr = row.avgTransfers, load = row.avgLoad;
    var nl = row.stationInfo.lines.length;
    return [
      { key: 'time', label: 'Среднее время', value: Math.round(avgTime) + ' мин', pct: Math.round(clamp(100 - avgTime * 1.5, 6, 100)) },
      { key: 'fair', label: 'Справедливость', value: 'разброс ' + Math.round(spread) + ' мин', pct: Math.round(clamp(100 - spread * 4, 6, 100)) },
      { key: 'transfers', label: 'Пересадки', value: fmtTransfers(tr), pct: Math.round(clamp(100 - tr * 40, 6, 100)) },
      { key: 'crowd', label: 'Загрузка линий', value: Math.round(load * 100) + '%', pct: Math.round(clamp(100 - load * 85, 6, 100)) },
      { key: 'hub', label: 'Узел метро', value: nl + ' ' + (nl === 1 ? 'линия' : nl < 5 ? 'линии' : 'линий'), pct: nl >= 3 ? 100 : (nl === 2 ? 65 : 35) }
    ];
  }

  function plan(network, origins) {
    if (!Array.isArray(origins) || origins.length < 2) throw new Error('Нужно минимум две станции');
    var resolved = [];
    var seen = {};
    origins.forEach(function (o) {
      var name = resolveStation(network, o);
      if (!name) throw new Error('Станция не найдена: ' + o);
      resolved.push(name);
    });
    var maps = resolved.map(function (name) {
      if (!seen[name]) seen[name] = dijkstra(network, name);
      return seen[name];
    });

    var rows = [];
    network.stationList.forEach(function (st) {
      var friends = [];
      for (var j = 0; j < resolved.length; j++) {
        var m = maps[j][st.name];
        if (!m) return;
        friends.push({
          origin: resolved[j],
          time: m.time,
          gen: m.gen,
          crowd: m.crowd,
          transfers: m.transfers,
          lines: m.lines,
          legs: m.legs,
          avgLoad: m.avgLoad,
          arrivalLine: m.arrivalLine
        });
      }
      var n = friends.length;
      var sumGen = 0, worstGen = -1, minGen = 1e18;
      var sumTime = 0, worstTime = -1, minTime = 1e18;
      var sumCrowd = 0, sumTr = 0, sumLoad = 0;
      for (var q = 0; q < n; q++) {
        var f = friends[q];
        sumGen += f.gen; if (f.gen > worstGen) worstGen = f.gen; if (f.gen < minGen) minGen = f.gen;
        sumTime += f.time; if (f.time > worstTime) worstTime = f.time; if (f.time < minTime) minTime = f.time;
        sumCrowd += f.crowd; sumTr += f.transfers; sumLoad += f.avgLoad;
      }
      var avgGen = sumGen / n;
      var spread = worstGen - minGen;
      var avgTr = sumTr / n;
      var avgCrowd = sumCrowd / n;
      var avgLoad = sumLoad / n;
      var nl = st.lines.length;
      var hub = HUB_BONUS[nl] != null ? HUB_BONUS[nl] : (nl >= 3 ? 1.4 : 0);
      var score = WEIGHTS.avg * avgGen + WEIGHTS.worst * worstGen + WEIGHTS.spread * spread +
        WEIGHTS.transfers * (avgTr * TRANSFER_MINUTES_IN_SCORE) + WEIGHTS.crowd * avgCrowd - WEIGHTS.hub * hub;
      var row = {
        station: st.name,
        stationInfo: st,
        score: score,
        avgGen: avgGen, worstGen: worstGen, minGen: minGen, spread: spread,
        avgTime: sumTime / n, worstTime: worstTime, minTime: minTime,
        avgTransfers: avgTr, avgCrowd: avgCrowd, avgLoad: avgLoad,
        hub: hub,
        friends: friends
      };
      row.explain = explain(row);
      rows.push(row);
    });

    rows.sort(function (a, b) {
      if (Math.abs(a.score - b.score) > 1e-9) return a.score - b.score;
      if (Math.abs(a.worstTime - b.worstTime) > 1e-9) return a.worstTime - b.worstTime;
      if (Math.abs(a.avgTransfers - b.avgTransfers) > 1e-9) return a.avgTransfers - b.avgTransfers;
      if (b.hub !== a.hub) return b.hub - a.hub;
      return a.station.localeCompare(b.station, 'ru');
    });

    return {
      best: rows[0],
      top: rows.slice(0, 5),
      total: rows.length,
      origins: resolved,
      weights: WEIGHTS,
      lineLoads: LINE_LOADS
    };
  }

  function getStats(network) {
    return {
      stations: network.stationList.length,
      lines: network.raw.lines.length,
      nodes: network.nodes.length,
      edges: network.edgeCount
    };
  }

  var api = {
    buildNetwork: buildNetwork,
    resolveStation: resolveStation,
    stationSuggestions: stationSuggestions,
    plan: plan,
    explain: explain,
    fmtTransfers: fmtTransfers,
    normalizeName: normalizeName,
    getStats: getStats,
    LINE_LOADS: LINE_LOADS,
    WEIGHTS: WEIGHTS
  };
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
  if (root) root.MetroMeet = api;
})(typeof window !== 'undefined' ? window : globalThis);
