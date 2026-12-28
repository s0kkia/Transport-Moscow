(function (root) {
  'use strict';

  var BASEMAP = { file: 'basemap.jpg', west: 37.241155, south: 55.511203, east: 37.973289, north: 55.94852 };
  var mapRef = null, stationsLayer = null, schematicLayer = null, linesLayer = null;
  var metroData = null, linesById = {}, stations = [], markerByName = {}, inited = false, mode = 'surface';

  function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function dotBackground(lineIds) {
    var colors = [];
    (lineIds || []).forEach(function (id) {
      var l = linesById[id];
      if (l && l.color && colors.indexOf(l.color) < 0) colors.push(l.color);
    });
    if (!colors.length) return '#64748b';
    if (colors.length === 1) return colors[0];
    var step = 100 / colors.length, parts = [];
    for (var i = 0; i < colors.length; i++) {
      parts.push(colors[i] + ' ' + (i * step).toFixed(2) + '% ' + ((i + 1) * step).toFixed(2) + '%');
    }
    return 'conic-gradient(' + parts.join(',') + ')';
  }
  function popupContent(st) {
    var el = document.createElement('div');
    el.className = 'msp';
    var head = document.createElement('div');
    head.className = 'msp-head'; head.textContent = st.n;
    el.appendChild(head);
    var lines = document.createElement('div');
    lines.className = 'msp-lines';
    (st.l || []).forEach(function (id) {
      var info = linesById[id] || { name: 'Линия ' + id, color: '#64748b' };
      var row = document.createElement('div');
      row.className = 'msp-line';
      var chip = document.createElement('span');
      chip.className = 'msp-chip';
      chip.style.background = info.color || '#64748b';
      chip.textContent = id;
      var nm = document.createElement('span');
      nm.textContent = info.name || ('Линия ' + id);
      row.appendChild(chip); row.appendChild(nm);
      lines.appendChild(row);
    });
    el.appendChild(lines);
    var actions = document.createElement('div');
    actions.className = 'msp-actions';
    [['from', 'Отсюда', 'msp-from'], ['to', 'Куда', 'msp-to']].forEach(function (a) {
      var b = document.createElement('button');
      b.type = 'button'; b.className = 'msp-btn ' + a[2]; b.textContent = a[1];
      b.addEventListener('click', function (ev) {
        ev.preventDefault(); ev.stopPropagation();
        if (root.RouteUI && typeof root.RouteUI.setStationPoint === 'function') {
          root.RouteUI.setStationPoint({ name: st.n, lat: Number(st.y), lon: Number(st.x), lines: st.l || [] }, a[0]);
        }
        if (mapRef) mapRef.closePopup();
      });
      actions.appendChild(b);
    });
    el.appendChild(actions);
    return el;
  }
  function createStationMarker(st) {
    var icon = L.divIcon({
      className: 'mstation-icon',
      html: '<div class="mstation-wrap"><div class="mstation-dot" style="background:' + dotBackground(st.l) + '"></div></div>',
      iconSize: [28, 28], iconAnchor: [14, 14], popupAnchor: [0, -13]
    });
    var marker = L.marker([Number(st.y), Number(st.x)], {
      icon: icon, zIndexOffset: 450, keyboard: false, title: st.n
    });
    marker.bindPopup(function () { return popupContent(st); }, {
      className: 'msp-pop', maxWidth: 280, minWidth: 220, autoPanPadding: [24, 24]
    });
    marker.bindTooltip(st.n, {
      permanent: true, direction: 'right', offset: [12, 0], className: 'mstation-label', interactive: false, opacity: 1
    });
    return marker;
  }
  function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }
  function updateZoomClasses() {
    if (!mapRef) return;
    var c = mapRef.getContainer(), z = mapRef.getZoom(), zc = clamp(z, 8, 20);
    var metro = mode === 'metro';
    var size = metro ? (5 + (zc - 8) * 1.9) : (5.5 + (zc - 8) * 2.2);
    size = clamp(size, metro ? 6 : 6.5, metro ? 20 : 23);
    c.style.setProperty('--mstation-size', size.toFixed(2) + 'px');
    c.style.setProperty('--mstation-border', clamp(size * 0.13, 1, 2.5).toFixed(2) + 'px');
    c.style.setProperty('--mstation-ring', clamp(size * 0.12, 1, 3).toFixed(2) + 'px');
    c.classList.toggle('mz-low', z < 11);
    c.classList.toggle('mz-mid', z >= 11 && z < 12);
    c.classList.toggle('mz-high', z >= 12);
  }
  function init(opts) {
    if (inited) return root.MetroLayer;
    inited = true;
    mapRef = opts.map;
    if (!mapRef.getPane('metroBgPane')) {
      var bgPane = mapRef.createPane('metroBgPane'); bgPane.style.zIndex = '250'; bgPane.style.pointerEvents = 'none';
    }
    if (!mapRef.getPane('metroLinesPane')) {
      var lnPane = mapRef.createPane('metroLinesPane'); lnPane.style.zIndex = '450'; lnPane.style.pointerEvents = 'none';
    }
    metroData = opts.metro || root.METRO_DATA || { lines: [], stations: [] };
    stations = metroData.stations || [];
    (metroData.lines || []).forEach(function (l) { linesById[l.id] = l; });
    stationsLayer = L.layerGroup();
    schematicLayer = L.layerGroup();
    linesLayer = L.layerGroup();

    var bounds = L.latLngBounds([BASEMAP.south, BASEMAP.west], [BASEMAP.north, BASEMAP.east]);
    var bg = L.imageOverlay(BASEMAP.file, bounds, { opacity: 0.94, interactive: false, pane: 'metroBgPane' });
    schematicLayer.addLayer(bg);
    (metroData.lines || []).forEach(function (line) {
      (line.segs || []).forEach(function (seg) {
        if (!seg || seg.length < 2) return;
        var pts = seg.map(function (p) { return [p[1], p[0]]; });
        var casing = L.polyline(pts, {
          color: '#0b1220', weight: 8, opacity: 0.7, lineJoin: 'round', lineCap: 'round', interactive: false, pane: 'metroLinesPane'
        });
        var core = L.polyline(pts, {
          color: line.color || '#64748b', weight: 4.5, opacity: 0.98, lineJoin: 'round', lineCap: 'round', interactive: false, pane: 'metroLinesPane'
        });
        linesLayer.addLayer(casing); linesLayer.addLayer(core);
      });
    });
    schematicLayer.addLayer(linesLayer);

    stations.forEach(function (st) {
      var marker = createStationMarker(st);
      markerByName[st.n] = marker;
      stationsLayer.addLayer(marker);
    });
    stationsLayer.addTo(mapRef);
    mapRef.on('zoom zoomend', updateZoomClasses);
    updateZoomClasses();
    return root.MetroLayer;
  }
  function setMode(nextMode) {
    if (!inited) return;
    mode = nextMode === 'metro' ? 'metro' : 'surface';
    var c = mapRef ? mapRef.getContainer() : null;
    if (c) c.classList.toggle('metro-mode', mode === 'metro');
    if (!mapRef) return;
    if (mode === 'metro') {
      if (!mapRef.hasLayer(schematicLayer)) schematicLayer.addTo(mapRef);
    } else if (mapRef.hasLayer(schematicLayer)) {
      mapRef.removeLayer(schematicLayer);
    }
    updateZoomClasses();
  }
  function getBounds() {
    var b = L.latLngBounds();
    stations.forEach(function (st) { b.extend([Number(st.y), Number(st.x)]); });
    return b;
  }
  root.MetroLayer = {
    init: init,
    setMode: setMode,
    getBounds: getBounds,
    getStationByName: function (name) { return markerByName[name] || null; },
    getMode: function () { return mode; }
  };
})(window);
