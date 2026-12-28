(function (root) {
  'use strict';

  var mapRef = null, routeLayer = null, network = null, getStopsFn = null;
  var NOMINATIM_SEARCH = 'https://nominatim.openstreetmap.org/search?format=jsonv2&limit=5&accept-language=ru&countrycodes=ru&viewbox=37.20,55.98,38.00,55.48&q=';
  var NOMINATIM_REVERSE = 'https://nominatim.openstreetmap.org/reverse?format=jsonv2&accept-language=ru&zoom=16&lat=';
  var FOOT_ROUTE = 'https://routing.openstreetmap.de/routed-foot/route/v1/foot/';
  var state = { from: null, to: null, pickRole: null, building: false, lastRoute: null, open: false, sug: { from: [], to: [] }, local: { from: [], to: [] } };
  var inputEls = {}, sugEls = {}, timer = {}, sugSeq = { from: 0, to: 0 }, buildSeq = 0, geoCache = new Map(), footCache = new Map();
  var E = {};

  function $(id) { return document.getElementById(id); }
  function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function norm(s) { return String(s == null ? '' : s).toLowerCase().replace(/ё/g, 'е').trim(); }
  function fmtDist(m) {
    if (m == null || !isFinite(m)) return '—';
    return m >= 1000 ? (m / 1000).toFixed(1).replace('.', ',') + ' км' : Math.round(m) + ' м';
  }
  function shortAddr(s) {
    var parts = String(s || '').split(', ').filter(Boolean);
    if (parts.length <= 3) return parts.join(', ');
    return parts.slice(0, 3).join(', ');
  }
  function safeColor(c) { return /^#[0-9a-f]{3,8}$/i.test(String(c || '')) ? String(c) : '#64748b'; }
  function contrastColor(hex) {
    hex = safeColor(hex).replace('#', '');
    if (hex.length === 3) hex = hex[0] + hex[0] + hex[1] + hex[1] + hex[2] + hex[2];
    var r = parseInt(hex.slice(0, 2), 16), g = parseInt(hex.slice(2, 4), 16), b = parseInt(hex.slice(4, 6), 16);
    return (r * 299 + g * 587 + b * 114) / 1000 > 150 ? '#07101f' : '#ffffff';
  }
  function typeRu(t) {
    t = String(t || '').toLowerCase();
    if (t.indexOf('tram') >= 0 || t.indexOf('трам') >= 0) return 'Трамвай';
    if (t.indexOf('trolley') >= 0 || t.indexOf('тролл') >= 0) return 'Троллейбус';
    return 'Автобус';
  }
  function transfersText(n) {
    if (!n) return 'Без пересадок';
    var m10 = n % 10, m100 = n % 100;
    var w = (m10 === 1 && m100 !== 11) ? 'пересадка' : ((m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14)) ? 'пересадки' : 'пересадок');
    return n + ' ' + w;
  }

  function openSheet() {
    if (state.open) return;
    var hadPanel = document.body.classList.contains('panelOpen');
    if (hadPanel && typeof root.closePanel === 'function') root.closePanel({ transition: true });
    document.body.classList.add('routeOpen');
    state.open = true;
    if (typeof root.overlayHistoryOpened === 'function') root.overlayHistoryOpened('route', hadPanel);
  }
  function closeSheet(fromHistory) {
    if (!state.open && !document.body.classList.contains('routeOpen')) return;
    document.body.classList.remove('routeOpen');
    state.open = false;
    closeAllSuggest();
    if (fromHistory !== true && typeof root.overlayHistoryClosed === 'function') root.overlayHistoryClosed('route');
  }
  function setBusy(on, label) {
    E.build.disabled = !!on;
    E.build.textContent = label || 'Построить маршрут';
  }
  function showError(msg) { E.error.textContent = msg; E.error.hidden = false; }
  function clearError() { E.error.hidden = true; E.error.textContent = ''; }
  function setPickUI(role) {
    var on = !!role;
    document.body.classList.toggle('pickMode', on);
    E.pickBanner.hidden = !on;
    if (on) E.pickText.textContent = role === 'from' ? 'Нажмите на карту: откуда поедем' : 'Нажмите на карту: куда поедем';
  }

  function init(opts) {
    mapRef = opts.map;
    getStopsFn = opts.getStops || function () { return root.STOPS_DATA || []; };
    routeLayer = L.layerGroup().addTo(mapRef);
    E = {
      sheet: $('routeSheet'), from: $('rsFrom'), to: $('rsTo'), fromSug: $('rsFromSuggest'), toSug: $('rsToSuggest'),
      error: $('rsError'), build: $('rsBuild'), result: $('rsResult'), clear: $('rsClear'), close: $('rsClose'),
      pickBanner: $('pickBanner'), pickText: $('pickText'), pickCancel: $('pickCancel')
    };
    inputEls = { from: E.from, to: E.to };
    sugEls = { from: E.fromSug, to: E.toSug };

    $('routeFab').addEventListener('click', openSheet);
    E.close.addEventListener('click', closeSheet);
    E.clear.addEventListener('click', resetAll);
    E.build.addEventListener('click', function () { buildRoute(); });
    E.pickCancel.addEventListener('click', function () { cancelPick(); openSheet(); });
    ['from', 'to'].forEach(function (role) {
      var input = inputEls[role], cap = role === 'from' ? 'From' : 'To';
      input.addEventListener('input', function () {
        var q = input.value.trim();
        if (state[role] && state[role].label !== q) {
          state[role] = null;
          buildSeq++;
          state.building = false;
          setBusy(false);
          clearRouteDrawing();
        }
        clearError();
        if (q.length < 2) { state.sug[role] = []; closeSuggest(role); return; }
        state.local[role] = localSuggestions(q);
        state.sug[role] = state.local[role];
        renderSuggest(role, q.length >= 3);
        clearTimeout(timer[role]);
        timer[role] = setTimeout(function () { fetchRemoteSuggest(role, q); }, 420);
      });
      input.addEventListener('keydown', function (e) {
        if (e.key === 'Enter') { e.preventDefault(); closeSuggest(role); buildRoute(); }
      });
      $('rs' + cap + 'Geo').addEventListener('click', function () { geoPoint(role); });
      $('rs' + cap + 'Map').addEventListener('click', function () { startPick(role); });
    });
    document.addEventListener('click', function (e) {
      if (!(e.target && e.target.closest && e.target.closest('.rsField'))) closeAllSuggest();
    });
  }

  function closeSuggest(role) {
    var el = sugEls[role];
    if (!el) return;
    el.hidden = true; el.innerHTML = '';
  }
  function closeAllSuggest() { closeSuggest('from'); closeSuggest('to'); }

  function localSuggestions(q) {
    var qn = norm(q), out = [], i;
    var stations = (root.METRO_DATA && root.METRO_DATA.stations) || [];
    var stHits = [];
    for (i = 0; i < stations.length; i++) {
      if (norm(stations[i].n).indexOf(qn) >= 0) stHits.push(stations[i]);
    }
    stHits.sort(function (a, b) { return norm(a.n).indexOf(qn) - norm(b.n).indexOf(qn); });
    stHits.slice(0, 5).forEach(function (st) {
      out.push({ kind: 'station', icon: '🚇', title: st.n, sub: 'Станция метро', tag: 'метро',
        lat: Number(st.y), lon: Number(st.x), label: 'м. ' + st.n });
    });
    var stops = getStopsFn ? getStopsFn() : [];
    var starts = [], inner = [];
    for (i = 0; i < stops.length; i++) {
      var sn = norm(stops[i][1]), pos = sn.indexOf(qn);
      if (pos < 0) continue;
      if (pos === 0) { if (starts.length < 3) starts.push(stops[i]); }
      else if (inner.length < 3) inner.push(stops[i]);
      if (starts.length >= 3 && inner.length >= 1) break;
    }
    starts.concat(inner).slice(0, 3).forEach(function (s) {
      out.push({ kind: 'stop', icon: '🚏', title: s[1], sub: 'Остановка наземного транспорта', tag: 'остановка',
        lat: Number(s[2]), lon: Number(s[3]), label: s[1] });
    });
    return out;
  }

  function renderSuggest(role, loading) {
    var box = sugEls[role], list = state.sug[role] || [];
    if (!list.length && !loading) { closeSuggest(role); return; }
    var html = list.map(function (it, i) {
      return '<div class="rsSug" data-i="' + i + '"><div class="ic">' + it.icon + '</div>' +
        '<div class="tx"><div class="nm">' + esc(it.title) + '</div><div class="sub">' + esc(it.sub || '') + '</div></div>' +
        '<div class="tag">' + esc(it.tag || '') + '</div></div>';
    }).join('');
    if (loading) html += '<div class="rsSug"><div class="ic">⏳</div><div class="tx"><div class="sub">Ищем адреса…</div></div></div>';
    box.innerHTML = html;
    box.hidden = false;
    Array.prototype.forEach.call(box.querySelectorAll('.rsSug[data-i]'), function (el) {
      el.addEventListener('click', function (ev) {
        ev.preventDefault(); ev.stopPropagation();
        var it = state.sug[role][Number(el.getAttribute('data-i'))];
        if (it) { closeSuggest(role); choosePoint(role, it); }
      });
    });
  }

  function fetchRemoteSuggest(role, q) {
    var key = norm(q), seq = ++sugSeq[role];
    function apply(items) {
      if (seq !== sugSeq[role]) return;
      if (inputEls[role].value.trim() !== q) return;
      state.sug[role] = localSuggestions(q).concat(items).slice(0, 12);
      renderSuggest(role, false);
    }
    if (geoCache.has(key)) { apply(geoCache.get(key)); return; }
    var url = NOMINATIM_SEARCH + encodeURIComponent(q) + '&limit=5';
    fetchTimeout(url, 8000).then(function (data) {
      var items = (Array.isArray(data) ? data : []).map(function (r) {
        var title = shortAddr(r.display_name || r.name || '');
        return { kind: 'address', icon: '📍', title: title, sub: (r.display_name && r.display_name !== title) ? r.display_name : 'Адрес',
          tag: 'адрес', lat: Number(r.lat), lon: Number(r.lon), label: title || r.display_name };
      }).filter(function (x) { return isFinite(x.lat) && isFinite(x.lon); });
      geoCache.set(key, items);
      apply(items);
    }).catch(function () {});
  }

  function choosePoint(role, pt, autoBuild) {
    if (!pt) return;
    var lat = Number(pt.lat), lon = Number(pt.lon);
    if (!isFinite(lat) || !isFinite(lon)) { showError('Некорректная точка на карте'); return; }
    var label = pt.label || pt.title || shortAddr(pt.display_name) || (lat.toFixed(5) + ', ' + lon.toFixed(5));
    state[role] = { lat: lat, lon: lon, label: label };
    if (inputEls[role]) inputEls[role].value = label;
    closeAllSuggest();
    clearError();
    buildSeq++;
    state.building = false;
    setBusy(false);
    clearRouteDrawing();
    if (autoBuild !== false && state.from && state.to) {
      setTimeout(function () { buildRoute(); }, 120);
    }
  }

  function setPoint(role, pt, autoBuild) {
    if (!pt) return;
    openSheet();
    choosePoint(role, pt, autoBuild !== false);
  }
  function setStationPoint(st, role) {
    if (!st) return;
    var label = st.label || ((st.lines && st.lines.length) ? 'м. ' + st.name : st.name);
    setPoint(role, { lat: Number(st.lat), lon: Number(st.lon), label: label, title: st.name }, true);
  }

  function resetAll() {
    buildSeq++;
    state.from = null; state.to = null; state.building = false; state.lastRoute = null; state.pickRole = null;
    setPickUI(null);
    closeAllSuggest();
    clearError();
    setBusy(false);
    if (E.from) E.from.value = '';
    if (E.to) E.to.value = '';
    E.result.innerHTML = '';
    E.clear.hidden = true;
    routeLayer.clearLayers();
  }

  function fetchTimeout(url, ms) {
    var ctrl = (typeof AbortController !== 'undefined') ? new AbortController() : null;
    var to = setTimeout(function () { if (ctrl) ctrl.abort(); }, ms || 8000);
    return fetch(url, ctrl ? { signal: ctrl.signal } : undefined)
      .then(function (r) { if (!r.ok) throw new Error('HTTP ' + r.status); return r.json(); })
      .finally(function () { clearTimeout(to); });
  }
  function reverseGeocode(role) {
    var ref = state[role];
    if (!ref) return;
    var lat = ref.lat, lon = ref.lon;
    fetchTimeout(NOMINATIM_REVERSE + lat + '&lon=' + lon, 7000).then(function (d) {
      if (state[role] !== ref) return;
      if (d && d.display_name) {
        var label = shortAddr(d.display_name);
        ref.label = label;
        if (inputEls[role]) inputEls[role].value = label;
      }
    }).catch(function () {});
  }
  function geoPoint(role) {
    if (!navigator.geolocation) { showError('Геолокация недоступна на устройстве.'); return; }
    clearError();
    showError('Определяем местоположение…');
    navigator.geolocation.getCurrentPosition(function (pos) {
      clearError();
      openSheet();
      choosePoint(role, { lat: pos.coords.latitude, lon: pos.coords.longitude, label: 'Моё местоположение' });
      reverseGeocode(role);
    }, function (err) {
      var msg = (err && err.code === 1) ? 'Доступ к геолокации запрещён. Разрешите его в настройках.' : 'Не удалось определить местоположение.';
      showError(msg);
    }, { enableHighAccuracy: true, timeout: 15000, maximumAge: 30000 });
  }
  function startPick(role) {
    state.pickRole = role;
    closeAllSuggest();
    clearError();
    closeSheet();
    setPickUI(role);
    if (mapRef && mapRef.closePopup) mapRef.closePopup();
  }
  function cancelPick() {
    state.pickRole = null;
    setPickUI(null);
  }
  function handleMapClick(latlng) {
    if (!state.pickRole) return false;
    var role = state.pickRole;
    state.pickRole = null;
    setPickUI(null);
    var lat = latlng.lat, lon = latlng.lng;
    openSheet();
    choosePoint(role, { lat: lat, lon: lon, label: lat.toFixed(5) + ', ' + lon.toFixed(5) });
    reverseGeocode(role);
    return true;
  }

  function localMatch(query) {
    var qn = norm(query);
    if (!qn) return null;
    var stations = (root.METRO_DATA && root.METRO_DATA.stations) || [], i, best = null;
    for (i = 0; i < stations.length; i++) {
      var sn = norm(stations[i].n);
      if (sn === qn) return { lat: Number(stations[i].y), lon: Number(stations[i].x), label: 'м. ' + stations[i].n };
      if (!best && sn.indexOf(qn) >= 0) best = stations[i];
    }
    if (best) return { lat: Number(best.y), lon: Number(best.x), label: 'м. ' + best.n };
    var stops = getStopsFn ? getStopsFn() : [], hit = null;
    for (i = 0; i < stops.length; i++) {
      var n = norm(stops[i][1]);
      if (n === qn) return { lat: Number(stops[i][2]), lon: Number(stops[i][3]), label: stops[i][1] };
      if (!hit && n.indexOf(qn) >= 0) hit = stops[i];
    }
    return hit ? { lat: Number(hit[2]), lon: Number(hit[3]), label: hit[1] } : null;
  }
  function geocodeFirst(query) {
    var local = localMatch(query);
    if (local) return Promise.resolve(local);
    var key = norm(query), cached = geoCache.get(key);
    if (cached && cached.length) return Promise.resolve({ lat: cached[0].lat, lon: cached[0].lon, label: cached[0].label || cached[0].title });
    var url = NOMINATIM_SEARCH + encodeURIComponent(query) + '&limit=1';
    return fetchTimeout(url, 8000).then(function (data) {
      var arr = Array.isArray(data) ? data : [];
      if (!arr.length) return null;
      var r = arr[0], title = shortAddr(r.display_name || r.name || '') || r.display_name;
      return { lat: Number(r.lat), lon: Number(r.lon), label: title };
    });
  }
  function footGeometry(a, b) {
    var a0 = Number(a[0]), a1 = Number(a[1]), b0 = Number(b[0]), b1 = Number(b[1]);
    var key = [a0.toFixed(6), a1.toFixed(6), b0.toFixed(6), b1.toFixed(6)].join('|');
    if (footCache.has(key)) return footCache.get(key);
    var url = FOOT_ROUTE + a1.toFixed(6) + ',' + a0.toFixed(6) + ';' + b1.toFixed(6) + ',' + b0.toFixed(6) +
      '?overview=full&geometries=geojson&steps=false&alternatives=false';
    var p = fetchTimeout(url, 5500).then(function (d) {
      var r = d && d.code === 'Ok' && d.routes && d.routes[0];
      var raw = r && r.geometry && r.geometry.coordinates;
      if (!raw || raw.length < 2) throw new Error('no foot geometry');
      var coords = raw.map(function (c) { return [Number(c[1]), Number(c[0])]; }).filter(function (c) {
        return isFinite(c[0]) && isFinite(c[1]);
      });
      if (coords.length < 2) throw new Error('bad foot geometry');
      return { coords: coords, distance: Number(r.distance) || 0, duration: Number(r.duration) || 0 };
    });
    footCache.set(key, p);
    p.catch(function () { footCache.delete(key); });
    if (footCache.size > 100) {
      var first = footCache.keys().next().value;
      if (first !== key) footCache.delete(first);
    }
    return p;
  }
  function samePoint(a, b) {
    return !!a && !!b && Math.abs(a[0] - b[0]) < 1e-7 && Math.abs(a[1] - b[1]) < 1e-7;
  }
  function exactWalkCoords(coords, a, b) {
    var out = coords.map(function (p) { return [Number(p[0]), Number(p[1])]; });
    if (!samePoint(out[0], a)) out.unshift([Number(a[0]), Number(a[1])]);
    if (!samePoint(out[out.length - 1], b)) out.push([Number(b[0]), Number(b[1])]);
    return out;
  }
  function recalcRouteTotals(route) {
    var total = 0, waitT = 0, rideT = 0, walkT = 0, walkM = 0, transit = 0;
    (route.legs || []).forEach(function (leg) {
      total += leg.time || 0;
      if (leg.kind === 'walk') { walkT += leg.time || 0; walkM += leg.distance || 0; }
      else { transit++; waitT += leg.waitTime || 0; rideT += leg.rideTime || 0; }
    });
    route.minutes = total > 0 ? Math.max(1, Math.round(total)) : 0;
    route.timeMinutes = total; route.walkMinutes = walkT; route.walkMeters = Math.round(walkM);
    route.waitMinutes = waitT; route.rideMinutes = rideT; route.transitLegs = transit;
    route.transfers = transit > 0 ? transit - 1 : 0; route.direct = transit === 0;
  }
  function alignWalkLegs(route, seq) {
    var jobs = [];
    (route.legs || []).forEach(function (leg) {
      if (leg.kind !== 'walk' || !leg.coords || leg.coords.length < 2) return;
      if ((leg.distance || 0) < 3) return;
      var a = leg.coords[0], b = leg.coords[leg.coords.length - 1];
      jobs.push(footGeometry(a, b).then(function (res) {
        if (seq !== buildSeq) return;
        leg.coords = exactWalkCoords(res.coords, a, b);
        leg.geometry = 'foot';
        if (res.distance > 0) leg.distance = res.distance;
        if (res.duration > 0) {
          leg.time = res.duration / 60;
          leg.minutes = leg.time > 0 ? Math.max(1, Math.round(leg.time)) : 0;
        }
      }).catch(function () {
        if (seq !== buildSeq) return;
        leg.coords = exactWalkCoords([[a[0], a[1]], [b[0], b[1]]], a, b);
        leg.geometry = 'direct';
      }));
    });
    return Promise.all(jobs).then(function () {
      if (seq === buildSeq) recalcRouteTotals(route);
    });
  }
  function ensureNetwork() {
    if (network) return network;
    if (!root.TransitRouter) throw new Error('модуль маршрутизации не загружен');
    var stops = root.STOPS_DATA || (getStopsFn ? getStopsFn() : null);
    var metro = root.METRO_DATA, surface = root.SURFACE_GRAPH;
    if (!Array.isArray(stops) || !metro || !surface) throw new Error('данные маршрутизации ещё не загружены');
    network = root.TransitRouter.createNetwork({ stops: stops, metro: metro, surface: surface });
    return network;
  }

  async function buildRoute() {
    if (state.building) return;
    clearError();
    var seq = ++buildSeq;
    state.building = true;
    try {
      for (var i = 0; i < 2; i++) {
        var role = i === 0 ? 'from' : 'to', inp = inputEls[role], q = inp ? inp.value.trim() : '';
        if (!state[role] && q) {
          setBusy(true, 'Ищем адрес…');
          var pt = null;
          try { pt = await geocodeFirst(q); } catch (e) { pt = null; }
          if (seq !== buildSeq) return;
          if (!pt) { showError('Не удалось найти адрес: «' + q + '». Уточните запрос или выберите точку на карте.'); return; }
          state[role] = { lat: pt.lat, lon: pt.lon, label: pt.label };
          inp.value = pt.label;
          closeAllSuggest();
          clearRouteDrawing();
        }
      }
      if (seq !== buildSeq) return;
      if (!state.from || !state.to) { showError('Укажите, откуда и куда поедем.'); return; }
      setBusy(true, 'Строим маршрут…');
      await new Promise(function (r) { setTimeout(r, 30); });
      if (seq !== buildSeq) return;
      var net = ensureNetwork();
      var route = root.TransitRouter.findRoute(net, [state.from.lat, state.from.lon], [state.to.lat, state.to.lon]);
      if (seq !== buildSeq) return;
      if (!route) {
        showError('Маршрут не найден. Попробуйте указать точки ближе к Москве или изменить адрес.');
        E.result.innerHTML = ''; E.clear.hidden = true;
        return;
      }
      if (root.MetroLayer && root.MetroLayer.getMode && root.MetroLayer.getMode() === 'metro' && typeof root.setLayerMode === 'function') {
        root.setLayerMode('surface', { skipRestore: true });
      }
      setBusy(true, 'Прокладываем пешие участки…');
      await alignWalkLegs(route, seq);
      if (seq !== buildSeq) return;
      state.lastRoute = route;
      renderRouteResult(route);
      drawRoute(route);
      E.clear.hidden = false;
    } catch (err) {
      if (seq === buildSeq) showError('Не удалось построить маршрут: ' + (err && err.message ? err.message : 'ошибка'));
    } finally {
      if (seq === buildSeq) { state.building = false; setBusy(false); }
    }
  }

  function fmtMin(m) {
    if (m == null) return '';
    if (m <= 0) return '0 мин';
    if (m < 1) return '<1 мин';
    return Math.round(m) + ' мин';
  }
  function pinMarker(role, pt) {
    var letter = role === 'from' ? 'A' : 'B', cls = role === 'from' ? 'a' : 'b';
    var icon = L.divIcon({
      className: 'route-pin-wrap',
      html: '<div class="route-pin ' + cls + '"><span>' + letter + '</span></div>',
      iconSize: [38, 38], iconAnchor: [19, 34]
    });
    L.marker([pt.lat, pt.lon], { icon: icon, zIndexOffset: 1800, interactive: false, keyboard: false }).addTo(routeLayer);
  }
  function drawPointMarkers() {
    if (!routeLayer) return;
    if (state.from) pinMarker('from', state.from);
    if (state.to) pinMarker('to', state.to);
  }
  function clearRouteDrawing() {
    if (routeLayer) routeLayer.clearLayers();
    state.lastRoute = null;
    if (E.result) E.result.innerHTML = '';
    if (E.clear) E.clear.hidden = true;
    drawPointMarkers();
  }

  function renderLeg(leg, idx, legs) {
    if (leg.kind === 'walk') {
      if ((leg.subtype === 'access' || leg.subtype === 'dest') && (leg.distance || 0) < 3) return null;
      var next = legs[idx + 1], title = 'Пешком', sub = fmtDist(leg.distance), st = leg.subtype;
      if (st === 'direct' || st === 'dest') title = 'Пешком до цели';
      else if (st === 'access') {
        var nm = next ? ((next.fromStop && next.fromStop.name) || (next.fromStation && next.fromStation.name) || '') : '';
        title = nm ? ('Пешком до «' + esc(nm) + '»') : 'Пешком до остановки';
        sub = (next && next.kind === 'metro' ? 'К станции метро · ' : 'До остановки · ') + sub;
      } else if (st === 'toMetro') { title = 'Пешком к метро'; sub = 'К станции метро · ' + sub; }
      else if (st === 'fromMetro') { title = 'Пешком от метро'; sub = 'От станции метро · ' + sub; }
      else if (st === 'transfer') { title = 'Переход на другую линию'; sub = leg.distance > 0 ? sub : 'Внутри станции'; }
      else if (st === 'stationwalk') { title = 'Переход между станциями'; sub = sub; }
      else if (st === 'stopwalk') { title = 'Переход между остановками'; sub = sub; }
      else { title = 'Переход пешком'; sub = sub; }
      return { walk: true, icon: '🚶', title: title, sub: sub, time: fmtMin(leg.minutes), wait: 0 };
    }
    if (leg.kind === 'surface') {
      var num = (leg.route && leg.route.n) ? leg.route.n : (leg.name || '?');
      var title = typeRu(leg.route && leg.route.t) + ' ' + esc(num);
      var sub = esc(leg.fromStop ? leg.fromStop.name : '') + ' → ' + esc(leg.toStop ? leg.toStop.name : '');
      return { icon: String(num), bg: safeColor(leg.color), color: contrastColor(leg.color), title: title,
        sub: sub, time: fmtMin(leg.minutes), wait: leg.waitTime > 0.9 ? Math.round(leg.waitTime) : 0 };
    }
    if (leg.kind === 'metro') {
      var line = leg.line || { id: '?', name: 'Метро', color: '#64748b' };
      var msub = esc(leg.fromStation ? leg.fromStation.name : '') + ' → ' + esc(leg.toStation ? leg.toStation.name : '');
      if (leg.stations && leg.stations.length > 2) msub += ' · ' + (leg.stations.length - 1) + ' перег.';
      return { icon: String(line.id), bg: safeColor(line.color), color: contrastColor(line.color),
        title: 'Метро · ' + esc(line.name), sub: msub, time: fmtMin(leg.minutes),
        wait: leg.waitTime > 0.9 ? Math.round(leg.waitTime) : 0 };
    }
    return null;
  }
  function renderRouteResult(route) {
    var chips = '';
    if (route.direct) {
      chips = '<span class="rsChip">🚶 Только пешком</span>';
    } else {
      chips += '<span class="rsChip">' + transfersText(route.transfers) + '</span>';
      if (route.walkMeters > 0) chips += '<span class="rsChip">🚶 ' + fmtDist(route.walkMeters) + '</span>';
      if (route.waitMinutes >= 1) chips += '<span class="rsChip">⏱ ожидание ~' + Math.round(route.waitMinutes) + ' мин</span>';
    }
    var html = '<div class="rsSummary"><div class="rsTotal">' + route.minutes + '<small>мин</small></div>' +
      '<div class="rsChips">' + chips + '</div></div>';
    html += (route.legs || []).map(function (leg, i) {
      var info = renderLeg(leg, i, route.legs);
      if (!info) return '';
      var style = '';
      if (info.bg) {
        var fs = info.icon.length > 4 ? 'font-size:9.5px;' : (info.icon.length > 2 ? 'font-size:11px;' : '');
        style = ' style="background:' + info.bg + ';color:' + info.color + ';' + fs + '"';
      }
      var wait = info.wait ? '<div class="rlegWait">Ожидание ~' + info.wait + ' мин</div>' : '';
      return '<div class="rleg"><div class="rlegIcon' + (info.walk ? ' walk' : '') + '"' + style + '>' + info.icon + '</div>' +
        '<div class="rlegMain"><div class="rlegTop"><div class="rlegTitle">' + info.title + '</div>' +
        '<div class="rlegTime">' + info.time + '</div></div>' +
        '<div class="rlegSub">' + info.sub + '</div>' + wait + '</div></div>';
    }).join('');
    html += '<div class="rsNote">Пешие участки проложены по дорогам и дорожкам. Расчёт примерный: время зависит от расписания, пробок и интервалов движения. ' +
      'Нажмите «Сбросить», чтобы задать новый маршрут.</div>';
    E.result.innerHTML = html;
  }
  function drawRoute(route) {
    if (!routeLayer) return;
    routeLayer.clearLayers();
    var allPts = [];
    (route.legs || []).forEach(function (leg) {
      var coords = leg.coords || [];
      if (coords.length < 2) return;
      if (leg.kind === 'walk' && (leg.subtype === 'access' || leg.subtype === 'dest') && (leg.distance || 0) < 3) return;
      var pts = coords.map(function (p) { return [p[0], p[1]]; });
      allPts = allPts.concat(pts);
      if (leg.kind === 'walk') {
        L.polyline(pts, { color: '#07101f', weight: 8, opacity: 0.82, lineJoin: 'round', lineCap: 'round', interactive: false }).addTo(routeLayer);
        L.polyline(pts, { color: '#e2e8f0', weight: 3.5, opacity: 0.96, dashArray: '2 8', lineCap: 'round', lineJoin: 'round', interactive: false }).addTo(routeLayer);
      } else if (leg.kind === 'metro') {
        var mc = safeColor(leg.color);
        L.polyline(pts, { color: '#07101f', weight: 17, opacity: 0.95, lineJoin: 'round', lineCap: 'round', interactive: false, className: 'route-metro-casing' }).addTo(routeLayer);
        L.polyline(pts, { color: '#ffffff', weight: 12, opacity: 0.97, lineJoin: 'round', lineCap: 'round', interactive: false, className: 'route-metro-rail' }).addTo(routeLayer);
        L.polyline(pts, { color: mc, weight: 8, opacity: 1, lineJoin: 'round', lineCap: 'round', interactive: false, className: 'route-metro-core' }).addTo(routeLayer);
        L.polyline(pts, { color: '#ffffff', weight: 2.4, opacity: 0.95, dashArray: '4 10', lineCap: 'butt', lineJoin: 'round', interactive: false, className: 'route-metro-hatch' }).addTo(routeLayer);
      } else {
        var color = safeColor(leg.color);
        L.polyline(pts, { color: '#07101f', weight: 11, opacity: 0.88, lineJoin: 'round', lineCap: 'round', interactive: false, className: 'route-surface-casing' }).addTo(routeLayer);
        L.polyline(pts, { color: color, weight: 7, opacity: 1, lineJoin: 'round', lineCap: 'round', interactive: false, className: 'route-surface-core' }).addTo(routeLayer);
      }
    });
    drawPointMarkers();
    if (allPts.length && mapRef) {
      var b = L.latLngBounds(allPts);
      if (b.isValid && b.isValid()) {
        var sheetH = E.sheet ? E.sheet.getBoundingClientRect().height : 0;
        var bottomPad = sheetH > 100 ? Math.min(Math.round(sheetH + 18), Math.round(window.innerHeight * 0.78)) : Math.min(Math.round(window.innerHeight * 0.5), 380);
        mapRef.fitBounds(b, { paddingTopLeft: [26, 76], paddingBottomRight: [26, bottomPad], maxZoom: 15, animate: true, duration: 0.55 });
      }
    }
  }

  root.RouteUI = {
    init: init,
    openSheet: openSheet,
    closeSheet: closeSheet,
    setPoint: setPoint,
    setStationPoint: setStationPoint,
    getPoint: function (role) { var p = state[role]; return p ? { lat: p.lat, lon: p.lon, label: p.label } : null; },
    getLastRoute: function () { return state.lastRoute; },
    handleMapClick: handleMapClick,
    startPick: startPick,
    cancelPick: cancelPick,
    buildRoute: buildRoute,
    resetAll: resetAll
  };
})(window);
