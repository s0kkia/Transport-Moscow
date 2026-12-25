/* Интерфейс «Место встречи!» — работает поверх app.js */
(function () {
  'use strict';

  function escapeHtml(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }

  var MEET_PALETTE = ['#38bdf8', '#f472b6', '#facc15', '#4ade80', '#a78bfa'];
  var STORAGE_KEY = 'meetState_v1';
  var network = null;
  var plan = null;
  var layer = null;
  var currentRow = null;
  var state = { count: 3, origins: ['', '', ''], selectedName: null };
  var activeSuggest = -1;
  var suggestInput = null;

  function $(id) { return document.getElementById(id); }
  function palette(i) { return MEET_PALETTE[i % MEET_PALETTE.length]; }

  function loadState() {
    try {
      var raw = localStorage.getItem(STORAGE_KEY);
      if (!raw) return;
      var obj = JSON.parse(raw);
      if (!obj || typeof obj !== 'object') return;
      var c = parseInt(obj.count, 10);
      if (c >= 2 && c <= 5) state.count = c;
      if (Array.isArray(obj.origins)) {
        state.origins = [];
        for (var i = 0; i < 5; i++) state.origins.push(typeof obj.origins[i] === 'string' ? obj.origins[i] : '');
      }
      while (state.origins.length < state.count) state.origins.push('');
    } catch (e) {}
  }

  function saveState() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify({
        count: state.count,
        origins: state.origins.slice(0, 5)
      }));
    } catch (e) {}
  }

  function ensureNetwork() {
    if (!network) {
      if (!window.METRO_DATA) throw new Error('Не загружены данные схемы метро');
      network = MetroMeet.buildNetwork(window.METRO_DATA);
    }
    return network;
  }

  function contrastColor(hex) {
    if (!/^#[0-9a-fA-F]{6}$/.test(hex || '')) return '#ffffff';
    var r = parseInt(hex.substr(1, 2), 16), g = parseInt(hex.substr(3, 2), 16), b = parseInt(hex.substr(5, 2), 16);
    var lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255;
    return lum > 0.62 ? '#08111f' : '#ffffff';
  }

  function lineInfo(id) {
    var l = network && network.linesById[id];
    return { id: id, name: l ? l.name : id, color: l ? l.color : '#64748b' };
  }

  function lineChip(id) {
    var l = lineInfo(id);
    return '<span class="lineChip" style="background:' + l.color + ';color:' + contrastColor(l.color) +
      '" title="' + escapeHtml(l.name) + '">' + escapeHtml(l.id) + '</span>';
  }

  function lineDots(info) {
    return (info || []).map(function (l) {
      return '<i class="ldot" style="background:' + l.color + '" title="' + escapeHtml(l.name) + '"></i>';
    }).join('');
  }

  function lineSequence(ids) {
    if (!ids || !ids.length) return '<span class="onFoot">уже здесь</span>';
    var out = [];
    for (var i = 0; i < ids.length; i++) {
      if (i) out.push('<span class="lineArrow">→</span>');
      out.push(lineChip(ids[i]));
    }
    return out.join('');
  }

  function pluralTransfers(n) {
    n = Math.round(n);
    if (n % 10 === 1 && n % 100 !== 11) return n + ' пересадка';
    if (n % 10 >= 2 && n % 10 <= 4 && (n % 100 < 12 || n % 100 > 14)) return n + ' пересадки';
    return n + ' пересадок';
  }

  function transferRange(row) {
    var mn = 99, mx = -1;
    row.friends.forEach(function (f) { if (f.transfers < mn) mn = f.transfers; if (f.transfers > mx) mx = f.transfers; });
    if (mn === 99) return '0';
    return mn === mx ? String(mn) : mn + '–' + mx;
  }

  function invalidateResult() {
    plan = null;
    currentRow = null;
    var box = $('meetResult');
    if (box) box.innerHTML = '';
    var err = $('meetError');
    if (err) { err.hidden = true; err.textContent = ''; }
  }

  function setError(msg) {
    var err = $('meetError');
    if (!err) return;
    if (!msg) { err.hidden = true; err.textContent = ''; }
    else { err.hidden = false; err.textContent = msg; }
  }

  /* ---------- Поля друзей и подсказки ---------- */
  function renderFriendFields() {
    var wrap = $('friendFields');
    if (!wrap) return;
    while (state.origins.length < state.count) state.origins.push('');
    while (state.origins.length < 5) state.origins.push('');
    var html = '';
    for (var i = 0; i < state.count; i++) {
      var val = state.origins[i] || '';
      html += '<div class="friendField" data-idx="' + i + '">' +
        '<div class="frAvatar" style="background:' + palette(i) + ';color:' + contrastColor(palette(i)) + '">' + (i + 1) + '</div>' +
        '<div class="stationWrap">' +
          '<input class="stationInput" id="meetStation' + i + '" type="text" value="' + escapeHtml(val) + '" ' +
            'placeholder="Станция метро…" autocomplete="off" autocapitalize="off" spellcheck="false" ' +
            'aria-label="Станция друга ' + (i + 1) + '">' +
          '<button type="button" class="stationClear" aria-label="Очистить станцию" title="Очистить">×</button>' +
          '<div class="suggest" hidden></div>' +
        '</div>' +
      '</div>';
    }
    wrap.innerHTML = html;
    wrap.querySelectorAll('.friendField').forEach(function (field, idx) {
      var input = field.querySelector('.stationInput');
      var clear = field.querySelector('.stationClear');
      updateClear(input, clear);
      if (state.origins[idx]) field.classList.remove('invalid');
    });
    updateCountChips();
    setError('');
  }

  function updateClear(input, btn) {
    if (!btn) btn = input && input.parentNode ? input.parentNode.querySelector('.stationClear') : null;
    if (btn) btn.hidden = !input || !input.value;
  }

  function highlightSuggestion(input) {
    var box = input.parentNode.querySelector('.suggest');
    if (!box) return;
    box.querySelectorAll('.suggestItem').forEach(function (el, i) {
      el.classList.toggle('active', i === activeSuggest);
      if (i === activeSuggest) {
        var top = el.offsetTop, bottom = top + el.offsetHeight;
        if (top < box.scrollTop) box.scrollTop = top;
        else if (bottom > box.scrollTop + box.clientHeight) box.scrollTop = bottom - box.clientHeight;
      }
    });
  }

  function showSuggestions(input, query) {
    var box = input.parentNode.querySelector('.suggest');
    if (!box) return;
    var q = (query || '').trim();
    if (q.length < 1) {
      box.hidden = true; box.innerHTML = ''; activeSuggest = -1; return;
    }
    var list;
    try { list = MetroMeet.stationSuggestions(ensureNetwork(), q, 8); }
    catch (e) { hideSuggestions(input); return; }
    if (!list.length) {
      box.innerHTML = '<div class="suggestEmpty">Станция не найдена</div>';
      box.hidden = false; activeSuggest = -1; return;
    }
    box.innerHTML = list.map(function (st, i) {
      return '<button type="button" class="suggestItem" data-name="' + escapeHtml(st.name) + '" data-i="' + i + '">' +
        '<span class="sName">' + escapeHtml(st.name) + '</span>' +
        '<span class="sLines">' + lineDots(st.lineInfo) + '</span>' +
      '</button>';
    }).join('');
    box.hidden = false;
    activeSuggest = -1;
    suggestInput = input;
    box.scrollTop = 0;
  }

  function hideSuggestions(input) {
    if (!input) return;
    var box = input.parentNode.querySelector('.suggest');
    if (box) box.hidden = true;
    activeSuggest = -1;
    if (suggestInput === input) suggestInput = null;
  }

  function hideAllSuggestions() {
    document.querySelectorAll('.suggest').forEach(function (b) { b.hidden = true; });
    activeSuggest = -1; suggestInput = null;
  }

  function chooseStation(input, name) {
    var field = input.closest('.friendField');
    var idx = field ? parseInt(field.dataset.idx, 10) : 0;
    input.value = name;
    state.origins[idx] = name;
    field.classList.remove('invalid');
    hideSuggestions(input);
    updateClear(input);
    saveState();
    setError('');
  }

  function updateCountChips() {
    document.querySelectorAll('.friendChip').forEach(function (b) {
      b.classList.toggle('active', parseInt(b.dataset.n, 10) === state.count);
    });
  }

  /* ---------- Результат ---------- */
  function explainRow(row) {
    return (row.explain || []).map(function (f) {
      return '<div class="whyRow">' +
        '<div class="whyTop"><span>' + escapeHtml(f.label) + '</span><b>' + escapeHtml(f.value) + '</b></div>' +
        '<div class="whyBar"><i style="width:' + f.pct + '%"></i></div>' +
      '</div>';
    }).join('');
  }

  function friendRow(f, i) {
    var t = Math.round(f.time);
    return '<div class="frRow">' +
      '<div class="frAvatar" style="background:' + palette(i) + ';color:' + contrastColor(palette(i)) + '">' + (i + 1) + '</div>' +
      '<div class="frMain">' +
        '<div class="frFrom">' + escapeHtml(f.origin) + '</div>' +
        '<div class="frLines">' + lineSequence(f.lines) + '</div>' +
      '</div>' +
      '<div class="frRight">' +
        '<div class="frTime"><b>' + t + '</b><span>мин</span></div>' +
        '<div class="frTr">' + (f.transfers ? pluralTransfers(f.transfers) : 'без пересадок') + '</div>' +
      '</div>' +
    '</div>';
  }

  function alternativesRow(selectedRow) {
    if (!plan || !plan.top) return '';
    return plan.top.map(function (r, i) {
      var active = r.station === selectedRow.station;
      var lines = r.stationInfo.lineInfo.map(function (l) {
        return '<i class="ldot" style="background:' + l.color + '" title="' + escapeHtml(l.name) + '"></i>';
      }).join('');
      return '<button type="button" class="altItem' + (active ? ' active' : '') + '" data-station="' + escapeHtml(r.station) + '">' +
        '<span class="altRank">' + (i + 1) + '</span>' +
        '<span class="altMain"><b>' + escapeHtml(r.station) + '</b><small>' + lines + '</small></span>' +
        '<span class="altTime"><b>' + Math.round(r.avgTime) + '</b> мин<small>до ' + Math.round(r.worstTime) + '</small></span>' +
      '</button>';
    }).join('');
  }

  function renderResult(row, scrollTo) {
    var box = $('meetResult');
    if (!box) return;
    currentRow = row;
    state.selectedName = row.station;
    var isBest = plan && plan.best && row.station === plan.best.station;
    var badge = isBest ? '🏆 Лучшее место' : '✨ Хороший вариант';
    var linesHtml = row.stationInfo.lineInfo.map(function (l) { return lineChip(l.id); }).join('');
    var lineNames = row.stationInfo.lineInfo.map(function (l) { return l.name; }).join(' · ');
    var hero = '<div class="resCard">' +
      '<div class="resTop">' +
        '<div class="resBadge">' + badge + '</div>' +
        '<div class="resStation">' + escapeHtml(row.station) + '</div>' +
        '<div class="resLineRow">' + linesHtml + '</div>' +
        '<div class="resLineNames">' + escapeHtml(lineNames) + '</div>' +
        '<div class="resMetrics">' +
          '<div class="resMetric"><b>' + Math.round(row.avgTime) + '</b><span>мин в среднем</span></div>' +
          '<div class="resMetric"><b>' + Math.round(row.worstTime) + '</b><span>макс. в пути</span></div>' +
          '<div class="resMetric"><b>' + transferRange(row) + '</b><span>пересадок</span></div>' +
        '</div>' +
      '</div>' +
      '<div class="resFriends">' + row.friends.map(friendRow).join('') + '</div>' +
      '<div class="resWhy">' +
        '<div class="whyTitle">Почему это место</div>' +
        '<div class="whyList">' + explainRow(row) + '</div>' +
      '</div>' +
      '<div class="resAltWrap">' +
        '<div class="altTitle">Топ-5 вариантов</div>' +
        '<div class="altList">' + alternativesRow(row) + '</div>' +
      '</div>' +
      '<div class="resBtns">' +
        '<button type="button" class="meetMapBtn" id="meetShowMap">🗺️ Показать на карте</button>' +
        '<button type="button" class="meetEditBtn" id="meetEdit">✏️ Изменить</button>' +
      '</div>' +
      '<div class="algoNote">Расчёт: время поездки и ожидания, пересадки, загрузка линий, разброс времени и узловой бонус станции. Это не геометрический центр, а баланс всех факторов.</div>' +
    '</div>';
    box.innerHTML = hero;
    if (scrollTo) {
      setTimeout(function () {
        try { box.scrollIntoView({ behavior: 'smooth', block: 'start' }); } catch (e) { box.scrollIntoView(); }
      }, 60);
    }
  }

  function drawPin(ctx, x, y, color, num, label) {
    if (label) {
      ctx.font = '600 11px system-ui,-apple-system,Segoe UI,Roboto,sans-serif';
      var tw = ctx.measureText(label).width;
      var lx = Math.max(8, Math.min(ctx.canvas.clientWidth - tw - 22, x - tw / 2 - 8));
      var ly = Math.max(8, y - 43);
      ctx.fillStyle = 'rgba(8,14,26,.88)';
      ctx.strokeStyle = 'rgba(148,163,184,.28)';
      ctx.lineWidth = 1;
      var r = 9;
      ctx.beginPath();
      ctx.moveTo(lx + r, ly);
      ctx.lineTo(lx + tw + 16 - r, ly);
      ctx.quadraticCurveTo(lx + tw + 16, ly, lx + tw + 16, ly + r);
      ctx.lineTo(lx + tw + 16, ly + 27 - r);
      ctx.quadraticCurveTo(lx + tw + 16, ly + 27, lx + tw + 16 - r, ly + 27);
      ctx.lineTo(lx + r, ly + 27);
      ctx.quadraticCurveTo(lx, ly + 27, lx, ly + 27 - r);
      ctx.lineTo(lx, ly + r);
      ctx.quadraticCurveTo(lx, ly, lx + r, ly);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
      ctx.fillStyle = '#e8f0fb';
      ctx.textAlign = 'left';
      ctx.textBaseline = 'middle';
      ctx.fillText(label, lx + 8, ly + 14);
    }
    ctx.beginPath();
    ctx.arc(x, y, 15, 0, Math.PI * 2);
    ctx.fillStyle = '#0b1220';
    ctx.fill();
    ctx.beginPath();
    ctx.arc(x, y, 13, 0, Math.PI * 2);
    ctx.fillStyle = color;
    ctx.fill();
    ctx.lineWidth = 2.5;
    ctx.strokeStyle = '#ffffff';
    ctx.stroke();
    ctx.fillStyle = contrastColor(color);
    ctx.font = '800 12px system-ui,-apple-system,Segoe UI,Roboto,sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(String(num), x, y + 0.5);
  }

  function drawStar(ctx, x, y, label) {
    if (label) {
      ctx.font = '700 11px system-ui,-apple-system,Segoe UI,Roboto,sans-serif';
      var tw = ctx.measureText(label).width;
      var lx = Math.max(8, Math.min(ctx.canvas.clientWidth - tw - 22, x - tw / 2 - 8));
      var ly = Math.min(ctx.canvas.clientHeight - 36, y + 31);
      ctx.fillStyle = 'rgba(8,14,26,.94)';
      ctx.strokeStyle = 'rgba(251,191,36,.65)';
      ctx.lineWidth = 1;
      var r = 9;
      ctx.beginPath();
      ctx.moveTo(lx + r, ly);
      ctx.lineTo(lx + tw + 16 - r, ly);
      ctx.quadraticCurveTo(lx + tw + 16, ly, lx + tw + 16, ly + r);
      ctx.lineTo(lx + tw + 16, ly + 26 - r);
      ctx.quadraticCurveTo(lx + tw + 16, ly + 26, lx + tw + 16 - r, ly + 26);
      ctx.lineTo(lx + r, ly + 26);
      ctx.quadraticCurveTo(lx, ly + 26, lx, ly + 26 - r);
      ctx.lineTo(lx, ly + r);
      ctx.quadraticCurveTo(lx, ly, lx + r, ly);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
      ctx.fillStyle = '#fde68a';
      ctx.textAlign = 'left';
      ctx.textBaseline = 'middle';
      ctx.fillText(label, lx + 8, ly + 13.5);
    }
    ctx.beginPath();
    ctx.arc(x, y, 25, 0, Math.PI * 2);
    ctx.fillStyle = 'rgba(245,158,11,.24)';
    ctx.fill();
    ctx.beginPath();
    ctx.arc(x, y, 20, 0, Math.PI * 2);
    ctx.fillStyle = '#f59e0b';
    ctx.fill();
    ctx.lineWidth = 3;
    ctx.strokeStyle = '#ffffff';
    ctx.stroke();
    ctx.font = '17px system-ui,-apple-system,Segoe UI,Roboto,sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('🤝', x, y + 1);
  }

  function drawMeetMap(row, canvas) {
    if (!row || !canvas) return;
    var dpr = Math.min(2, window.devicePixelRatio || 1);
    var rect = canvas.getBoundingClientRect();
    var W = Math.max(280, Math.round(rect.width || window.innerWidth));
    var H = Math.max(260, Math.round(rect.height || (window.innerHeight - 100)));
    canvas.width = Math.round(W * dpr);
    canvas.height = Math.round(H * dpr);
    var ctx = canvas.getContext('2d');
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.fillStyle = '#0b1220';
    ctx.fillRect(0, 0, W, H);

    var pts = [];
    row.friends.forEach(function (f) {
      var st = network.stationByName[f.origin];
      if (st) pts.push([st.x, st.y]);
    });
    if (row.stationInfo) pts.push([row.stationInfo.x, row.stationInfo.y]);
    if (!pts.length) return;

    var minLon = pts[0][0], maxLon = pts[0][0], minLat = pts[0][1], maxLat = pts[0][1];
    pts.forEach(function (p) {
      if (p[0] < minLon) minLon = p[0];
      if (p[0] > maxLon) maxLon = p[0];
      if (p[1] < minLat) minLat = p[1];
      if (p[1] > maxLat) maxLat = p[1];
    });
    var midLat = (minLat + maxLat) / 2;
    var kx = Math.cos(midLat * Math.PI / 180);
    var spanX = Math.max((maxLon - minLon) * kx, 0.055);
    var spanY = Math.max(maxLat - minLat, 0.040);
    var pad = 42;
    var scale = Math.min((W - pad * 2) / spanX, (H - pad * 2) / spanY);
    var cx = (minLon + maxLon) / 2, cy = (minLat + maxLat) / 2;
    function proj(lon, lat) {
      return [W / 2 + (lon - cx) * kx * scale, H / 2 - (lat - cy) * scale];
    }

    /* Все линии метро — приглушённым фоном */
    (network.raw.lines || []).forEach(function (line) {
      ctx.strokeStyle = line.color || '#64748b';
      ctx.globalAlpha = 0.28;
      ctx.lineWidth = 3;
      ctx.lineCap = 'round';
      ctx.lineJoin = 'round';
      (line.segs || []).forEach(function (seg) {
        if (!seg || !seg.length) return;
        ctx.beginPath();
        seg.forEach(function (p, i) {
          var q = proj(p[0], p[1]);
          if (i) ctx.lineTo(q[0], q[1]); else ctx.moveTo(q[0], q[1]);
        });
        ctx.stroke();
      });
    });
    ctx.globalAlpha = 1;

    /* Станции в видимой области */
    (network.raw.stations || []).forEach(function (st) {
      var q = proj(st.x, st.y);
      if (q[0] < -8 || q[0] > W + 8 || q[1] < -8 || q[1] > H + 8) return;
      ctx.fillStyle = '#334155';
      ctx.beginPath();
      ctx.arc(q[0], q[1], 2, 0, Math.PI * 2);
      ctx.fill();
    });

    /* Линии к месту встречи от каждого друга */
    var dst = row.stationInfo;
    var dq = proj(dst.x, dst.y);
    row.friends.forEach(function (f, i) {
      var st = network.stationByName[f.origin];
      if (!st) return;
      var q = proj(st.x, st.y);
      ctx.strokeStyle = palette(i);
      ctx.globalAlpha = 0.55;
      ctx.lineWidth = 2;
      ctx.setLineDash([5, 5]);
      ctx.beginPath();
      ctx.moveTo(q[0], q[1]);
      ctx.lineTo(dq[0], dq[1]);
      ctx.stroke();
      ctx.setLineDash([]);
      ctx.globalAlpha = 1;
      drawPin(ctx, q[0], q[1], palette(i), i + 1, 'Друг ' + (i + 1) + ': ' + f.origin);
    });
    drawStar(ctx, dq[0], dq[1], 'Место встречи: ' + dst.name);
  }

  function renderMapLegend(row) {
    var box = $('mapLegend');
    if (!box) return;
    var items = row.friends.map(function (f, i) {
      return '<span><i style="background:' + palette(i) + '"></i>' + escapeHtml(f.origin) + '</span>';
    });
    items.push('<span><i style="background:#f59e0b"></i>Встреча: ' + escapeHtml(row.station) + '</span>');
    box.innerHTML = items.join('');
  }

  function showOnMap(row) {
    if (!row) return;
    var ov = $('mapOverlay');
    var canvas = $('meetMapCanvas');
    if (!ov || !canvas) return;
    ov.hidden = false;
    var sub = $('mapSubtitle');
    if (sub) sub.textContent = 'Встреча: ' + row.station;
    renderMapLegend(row);
    hideAllSuggestions();
    requestAnimationFrame(function () {
      drawMeetMap(row, canvas);
    });
  }

  /* ---------- Действия ---------- */
  function collectOrigins() {
    var net;
    try { net = ensureNetwork(); }
    catch (e) { setError(e.message); return null; }
    var fields = document.querySelectorAll('#friendFields .friendField');
    var origins = [], firstBad = null;
    fields.forEach(function (field, i) {
      var input = field.querySelector('.stationInput');
      var text = (input.value || '').trim();
      var name = text ? MetroMeet.resolveStation(net, text) : null;
      if (!name) {
        field.classList.add('invalid');
        if (!firstBad) firstBad = input;
        origins.push('');
      } else {
        field.classList.remove('invalid');
        if (input.value !== name) input.value = name;
        state.origins[i] = name;
        origins.push(name);
      }
    });
    if (firstBad) {
      setError('Выберите станцию из списка для каждого друга.');
      try { firstBad.focus(); } catch (e) {}
      return null;
    }
    if (!origins.length) {
      setError('Добавьте хотя бы двух друзей.');
      return null;
    }
    saveState();
    return origins;
  }

  function runFind(scroll) {
    setError('');
    var origins = collectOrigins();
    if (!origins) return null;
    var net;
    try { net = ensureNetwork(); }
    catch (e) { setError(e.message); return null; }
    try {
      plan = MetroMeet.plan(net, origins);
      state.selectedName = plan.best.station;
      saveState();
      renderResult(plan.best, scroll !== false);
      return plan;
    } catch (e) {
      setError(e.message || 'Не удалось рассчитать место встречи');
      return null;
    }
  }

  function openMeeting() {
    var mapClose = $('mapClose');
    if (mapClose) mapClose.addEventListener('click', function () {
      var mo = $('mapOverlay');
      if (mo) mo.hidden = true;
    });
    window.addEventListener('resize', function () {
      var mo = $('mapOverlay');
      var canvas = $('meetMapCanvas');
      if (mo && !mo.hidden && currentRow && canvas) drawMeetMap(currentRow, canvas);
    });
    var ov = $('meetOverlay');
    if (!ov) return;
    ov.hidden = false;
    document.body.classList.add('meetOpen');
    hideAllSuggestions();
    renderFriendFields();
    var net;
    try { net = ensureNetwork(); } catch (e) { return; }
    var all = true;
    for (var i = 0; i < state.count; i++) {
      if (!state.origins[i] || !MetroMeet.resolveStation(net, state.origins[i])) { all = false; break; }
    }
    if (all) runFind(false);
  }

  function closeMeeting() {
    if (window.parent && window.parent !== window) {
      window.parent.postMessage({ type: 'meetClose' }, '*');
      return;
    }
    if (window.MetroBridge && typeof window.MetroBridge.close === 'function') {
      window.MetroBridge.close();
      return;
    }
    var ov = $('meetOverlay');
    if (!ov) return;
    ov.hidden = true;
    document.body.classList.remove('meetOpen');
    hideAllSuggestions();
  }

  function bindEvents() {
    var btn = $('meetBtn');
    if (btn) btn.addEventListener('click', openMeeting);
    var close = $('meetClose');
    if (close) close.addEventListener('click', closeMeeting);
    var ov = $('meetOverlay');
    if (ov) ov.addEventListener('click', function (e) { if (e.target === ov) closeMeeting(); });

    var chips = $('friendChips');
    if (chips) chips.addEventListener('click', function (e) {
      var b = e.target.closest ? e.target.closest('.friendChip') : null;
      if (!b) return;
      var n = parseInt(b.dataset.n, 10);
      if (!(n >= 2 && n <= 5) || n === state.count) return;
      state.count = n;
      while (state.origins.length < 5) state.origins.push('');
      invalidateResult();
      renderFriendFields();
      saveState();
    });

    var fields = $('friendFields');
    if (fields) {
      fields.addEventListener('input', function (e) {
        var input = e.target;
        if (!input || !input.classList || !input.classList.contains('stationInput')) return;
        var field = input.closest('.friendField');
        var idx = field ? parseInt(field.dataset.idx, 10) : 0;
        state.origins[idx] = input.value;
        field.classList.remove('invalid');
        updateClear(input);
        saveState();
        setError('');
        if (plan) invalidateResult();
        showSuggestions(input, input.value);
      });
      fields.addEventListener('focusin', function (e) {
        var input = e.target;
        if (input && input.classList && input.classList.contains('stationInput') && input.value.trim()) {
          showSuggestions(input, input.value);
        }
      });
      fields.addEventListener('keydown', function (e) {
        var input = e.target;
        if (!input || !input.classList || !input.classList.contains('stationInput')) return;
        var box = input.parentNode.querySelector('.suggest');
        var items = box ? box.querySelectorAll('.suggestItem') : [];
        if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
          if (!items.length) return;
          e.preventDefault();
          if (box.hidden) { showSuggestions(input, input.value); items = box.querySelectorAll('.suggestItem'); }
          if (!items.length) return;
          if (e.key === 'ArrowDown') activeSuggest = (activeSuggest + 1) % items.length;
          else activeSuggest = (activeSuggest - 1 + items.length) % items.length;
          highlightSuggestion(input);
        } else if (e.key === 'Enter') {
          if (box && !box.hidden && items.length) {
            e.preventDefault();
            var pick = items[activeSuggest >= 0 ? activeSuggest : 0];
            if (pick) chooseStation(input, pick.dataset.name);
          } else {
            try {
              var nm = MetroMeet.resolveStation(ensureNetwork(), input.value);
              if (nm) chooseStation(input, nm);
            } catch (err) {}
          }
        } else if (e.key === 'Escape') {
          if (box && !box.hidden) { e.preventDefault(); e.stopPropagation(); hideSuggestions(input); }
        }
      });
      fields.addEventListener('click', function (e) {
        var item = e.target.closest ? e.target.closest('.suggestItem') : null;
        if (item) {
          var input = item.closest('.friendField').querySelector('.stationInput');
          chooseStation(input, item.dataset.name);
          return;
        }
        var clear = e.target.closest ? e.target.closest('.stationClear') : null;
        if (clear) {
          var inp = clear.closest('.friendField').querySelector('.stationInput');
          inp.value = '';
          var idx = parseInt(clear.closest('.friendField').dataset.idx, 10);
          state.origins[idx] = '';
          clear.closest('.friendField').classList.remove('invalid');
          updateClear(inp);
          hideSuggestions(inp);
          saveState();
          if (plan) invalidateResult();
          try { inp.focus(); } catch (err) {}
        }
      });
    }

    document.addEventListener('click', function (e) {
      if (e.target && e.target.closest && e.target.closest('.friendField')) return;
      hideAllSuggestions();
    });

    var find = $('meetFindBtn');
    if (find) find.addEventListener('click', function () { runFind(true); });
    var reset = $('meetResetBtn');
    if (reset) reset.addEventListener('click', function () {
      state.origins = ['', '', '', '', ''];
      invalidateResult();
      renderFriendFields();
      saveState();
    });
    var example = $('meetExampleBtn');
    if (example) example.addEventListener('click', function () {
      var samples = ['ВДНХ', 'Юго-Западная', 'Парк Победы', 'Речной вокзал', 'Новогиреево'];
      while (state.origins.length < 5) state.origins.push('');
      for (var i = 0; i < state.count; i++) state.origins[i] = samples[i];
      invalidateResult();
      renderFriendFields();
      runFind(true);
    });

    var result = $('meetResult');
    if (result) result.addEventListener('click', function (e) {
      var t = e.target;
      if (!t || !t.closest) return;
      if (t.closest('#meetShowMap')) { showOnMap(currentRow); return; }
      if (t.closest('#meetEdit')) {
        var body = $('meetBody');
        if (body) body.scrollTo({ top: 0, behavior: 'smooth' });
        var inp = document.querySelector('#friendFields .stationInput');
        if (inp) setTimeout(function () { try { inp.focus(); } catch (err) {} }, 220);
        return;
      }
      var alt = t.closest('.altItem');
      if (alt && plan) {
        var name = alt.dataset.station;
        var row = null;
        for (var i = 0; i < plan.top.length; i++) if (plan.top[i].station === name) { row = plan.top[i]; break; }
        if (row) renderResult(row, true);
      }
    });

    document.addEventListener('keydown', function (e) {
      if (e.key !== 'Escape') return;
      var mapOverlay = $('mapOverlay');
      if (mapOverlay && !mapOverlay.hidden) {
        mapOverlay.hidden = true;
        e.preventDefault();
        e.stopImmediatePropagation();
        return;
      }
      var overlay = $('meetOverlay');
      if (!overlay || overlay.hidden) return;
      if (document.querySelector('#friendFields .suggest:not([hidden])')) return;
      closeMeeting();
      e.preventDefault();
      e.stopImmediatePropagation();
    }, true);
  }

  function init() {
    loadState();
    if (!document.getElementById('meetOverlay')) return;
    bindEvents();
    renderFriendFields();
    openMeeting();
  }

  window.MeetUI = {
    open: openMeeting,
    close: closeMeeting,
    find: runFind,
    getPlan: function () { return plan; }
  };
  init();
})();
