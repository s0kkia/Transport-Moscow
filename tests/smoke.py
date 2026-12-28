import asyncio, argparse, sys
from pathlib import Path
from playwright.async_api import async_playwright

async def run(base_url, shot_dir=None):
    errors = []
    checks = []
    def ok(name, cond, detail=''):
        checks.append((name, bool(cond), detail))
        if not cond:
            raise AssertionError(f'{name}: {detail}')

    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True, args=['--no-sandbox'])
        ctx = await browser.new_context(viewport={'width': 390, 'height': 844}, device_scale_factor=2, locale='ru-RU')
        page = await ctx.new_page()
        page.on('pageerror', lambda e: errors.append(str(e)))
        await page.goto(base_url + '/index.html', wait_until='domcontentloaded')
        await page.wait_for_selector('.mstation-dot', timeout=20000)
        await page.wait_for_timeout(1200)

        ok('title', (await page.title()) == 'Москва Транспорт и Метро', await page.title())
        data = await page.evaluate('''() => ({
            stops: window.STOPS_DATA && window.STOPS_DATA.length,
            surfaceRoutes: window.SURFACE_GRAPH && window.SURFACE_GRAPH.routes && window.SURFACE_GRAPH.routes.length,
            metroStations: window.METRO_DATA && window.METRO_DATA.stations && window.METRO_DATA.stations.length,
            router: typeof window.TransitRouter,
            routeUI: typeof window.RouteUI,
            version: (typeof APP_VERSION_NAME !== 'undefined' ? APP_VERSION_NAME : null)
        })''')
        ok('data-stops', data['stops'] == 13777, str(data))
        ok('data-surface', data['surfaceRoutes'] == 923, str(data))
        ok('data-metro', data['metroStations'] == 239, str(data))
        ok('modules', data['router'] == 'object' and data['routeUI'] == 'object', str(data))
        ok('app-version', data['version'] == '4.5', str(data))
        ok('station-dots', await page.locator('.mstation-dot').count() == 239)
        ok('surface-mode-initial', 'metro-mode' not in (await page.locator('#map').get_attribute('class')))
        ok('nearbar-visible-initial', await page.locator('#nearBar').is_visible())
        async def station_dot_width():
            return await page.locator('.mstation-dot').first.evaluate('el => parseFloat(getComputedStyle(el).width)')
        await page.evaluate('() => { map.setZoom(14, {animate: false}); }')
        await page.wait_for_timeout(350)
        surface_wide = await station_dot_width()
        await page.evaluate('() => { map.setZoom(9, {animate: false}); }')
        await page.wait_for_timeout(350)
        surface_narrow = await station_dot_width()
        ok('station-dots-shrink-surface', surface_wide > 16 and surface_narrow < surface_wide * 0.6, f'{surface_narrow} -> {surface_wide}')

        await page.click('#layerToggle')
        await page.wait_for_timeout(1300)
        ok('metro-mode', 'metro-mode' in (await page.locator('#map').get_attribute('class')))
        ok('metro-lines', await page.locator('.leaflet-metroLines-pane path').count() > 20, str(await page.locator('.leaflet-metroLines-pane path').count()))
        ok('nearbar-hidden-metro', not await page.locator('#nearBar').is_visible())
        await page.evaluate('() => { map.setZoom(15, {animate: false}); }')
        await page.wait_for_timeout(350)
        metro_wide = await station_dot_width()
        await page.evaluate('() => { map.setZoom(9, {animate: false}); }')
        await page.wait_for_timeout(350)
        metro_narrow = await station_dot_width()
        ok('station-dots-shrink-metro', metro_wide > 15 and metro_narrow < metro_wide * 0.6, f'{metro_narrow} -> {metro_wide}')
        if shot_dir:
            await page.screenshot(path=str(Path(shot_dir) / 'metro.png'))
        await page.click('#layerToggle')
        await page.wait_for_timeout(900)
        ok('surface-mode-back', 'metro-mode' not in (await page.locator('#map').get_attribute('class')))
        ok('station-dots-back', await page.locator('.mstation-dot').count() == 239)

        await page.click('#routeFab')
        await page.wait_for_timeout(400)
        ok('route-open', 'routeOpen' in (await page.locator('body').get_attribute('class')))
        ok('nearbar-hidden-route', not await page.locator('#nearBar').is_visible())
        await page.fill('#rsFrom', 'ВДНХ')
        await page.wait_for_timeout(700)
        from_count = await page.locator('#rsFromSuggest .rsSug').count()
        ok('from-suggestions', from_count >= 1, str(from_count))
        await page.locator('#rsFromSuggest .rsSug').first.click()
        await page.fill('#rsTo', 'Охотный ряд')
        await page.wait_for_timeout(700)
        to_count = await page.locator('#rsToSuggest .rsSug').count()
        ok('to-suggestions', to_count >= 1, str(to_count))
        await page.locator('#rsToSuggest .rsSug').first.click()
        await page.wait_for_selector('#rsResult .rleg', timeout=20000)
        await page.wait_for_timeout(350)
        result_text = await page.locator('#rsResult').inner_text()
        ok('route-summary', '1 пересадка' in result_text and 'мин' in result_text and '🚶' in result_text, result_text[:220])
        ok('route-legs', await page.locator('.rleg').count() == 3, str(await page.locator('.rleg').count()))
        ok('route-lines', await page.locator('.leaflet-overlay-pane path').count() >= 4)
        ok('metro-highlight', await page.locator('.route-metro-core').count() >= 1 and await page.locator('.route-metro-hatch').count() >= 1)
        metro_geom = await page.evaluate('''() => {
            const net = TransitRouter.createNetwork({stops: STOPS_DATA, metro: METRO_DATA, surface: SURFACE_GRAPH});
            const a = METRO_DATA.stations.find(s => s.n === 'Бабушкинская');
            const b = METRO_DATA.stations.find(s => s.n === 'Ботанический сад');
            if (!a || !b) return {ok: false, why: 'stations'};
            const r = TransitRouter.findRoute(net, [a.y, a.x], [b.y, b.x], {directWalkMaxM: 0});
            const leg = r && (r.legs || []).find(l => l.kind === 'metro' && l.lineId === '6');
            if (!leg) return {ok: false, why: 'leg'};
            const line = METRO_DATA.lines.find(l => l.id === '6'), segs = line ? (line.segs || []) : [];
            const distToLine = (lat, lon) => {
                let best = Infinity, cos = Math.cos(lat * Math.PI / 180);
                for (const seg of segs) for (let i = 0; i < seg.length - 1; i++) {
                    const p = seg[i], q = seg[i + 1];
                    const ax = p[0] * cos, ay = p[1], bx = q[0] * cos, by = q[1], px = lon * cos, py = lat;
                    const dx = bx - ax, dy = by - ay, l2 = dx * dx + dy * dy;
                    const t = l2 ? Math.max(0, Math.min(1, ((px - ax) * dx + (py - ay) * dy) / l2)) : 0;
                    best = Math.min(best, Math.hypot(px - (ax + dx * t), py - (ay + dy * t)) * 111320);
                }
                return best;
            };
            const coords = leg.coords || [], dev = coords.map(c => distToLine(c[0], c[1]));
            return {ok: true, line: leg.lineId, n: coords.length, stations: (leg.stations || []).length,
                    maxDev: Math.max(...dev), start: coords[0], end: coords[coords.length - 1],
                    startStation: [a.y, a.x], endStation: [b.y, b.x]};
        }''')
        ok('metro-route-follows-line', metro_geom['ok'] and metro_geom['line'] == '6' and metro_geom['n'] > metro_geom['stations'] + 3 and metro_geom['maxDev'] < 15 and abs(metro_geom['start'][0] - metro_geom['startStation'][0]) < 1e-6 and abs(metro_geom['end'][1] - metro_geom['endStation'][1]) < 1e-6, str(metro_geom))
        walk_info = await page.evaluate('''() => {
            const r = RouteUI.getLastRoute();
            return (r ? r.legs : []).filter(l => l.kind === 'walk').map(l => ({
                sub: l.subtype, geom: l.geometry, n: (l.coords || []).length,
                valid: (l.coords || []).every(c => Number.isFinite(c[0]) && Number.isFinite(c[1]))
            }));
        }''')
        ok('walk-geometry', bool(walk_info) and all(w['valid'] and (w['geom'] != 'foot' or w['n'] > 2) for w in walk_info), str(walk_info))
        exact = await page.evaluate('''() => {
            const net = TransitRouter.createNetwork({stops: STOPS_DATA, metro: METRO_DATA, surface: SURFACE_GRAPH});
            const p = SURFACE_GRAPH.paths.find(p => p.g && p.s.length > 8);
            const ids = p.s.slice(0, 6), a = STOPS_DATA[ids[0]], b = STOPS_DATA[ids[ids.length - 1]];
            const r = TransitRouter.findRoute(net, [a[2], a[3]], [b[2], b[3]], {directWalkMaxM: 0});
            const l = r.legs.find(l => l.kind === 'surface');
            if (!l) return {ok: false};
            const first = l.coords[0], last = l.coords[l.coords.length - 1];
            return {ok: first[0] === a[2] && first[1] === a[3] && last[0] === b[2] && last[1] === b[3], n: l.coords.length};
        }''')
        ok('surface-exact-ends', exact['ok'] and exact['n'] > 2, str(exact))
        route517 = await page.evaluate('''() => {
            const net = TransitRouter.createNetwork({stops: STOPS_DATA, metro: METRO_DATA, surface: SURFACE_GRAPH});
            const dest = STOPS_DATA.find(s => s[1] === 'Сельскохозяйственная улица, 46' && Math.abs(s[2] - 55.850002) < 1e-6 && Math.abs(s[3] - 37.626877) < 1e-6);
            if (!dest) return {ok: false, why: 'stop'};
            const r = TransitRouter.findRoute(net, [55.84487, 37.63815], [dest[2], dest[3]], {directWalkMaxM: 0});
            const l = r && r.legs.find(x => x.kind === 'surface' && x.route && x.route.n === '517');
            if (!l) return {ok: false, why: 'leg'};
            const coords = l.coords || [];
            let maxJump = 0;
            for (let i = 1; i < coords.length; i++) maxJump = Math.max(maxJump, TransitRouter.haversine(coords[i - 1], coords[i]));
            return {ok: true, n: coords.length, maxLat: Math.max(...coords.map(c => c[0])),
                    maxJump: maxJump, first: coords[0], last: coords[coords.length - 1], dest: [dest[2], dest[3]]};
        }''')
        ok('surface-route-517-no-loop-jump', route517['ok'] and route517['n'] > 4 and route517['maxLat'] < 55.855 and route517['maxJump'] < 800 and abs(route517['last'][0] - route517['dest'][0]) < 1e-5 and abs(route517['last'][1] - route517['dest'][1]) < 1e-5, str(route517))
        sheet_h = await page.locator('#routeSheet').evaluate('el => el.getBoundingClientRect().height')
        ok('sheet-height', 250 <= sheet_h <= 700, str(sheet_h))
        if shot_dir:
            await page.screenshot(path=str(Path(shot_dir) / 'route.png'))

        await page.click('#rsClear')
        await page.wait_for_timeout(200)
        ok('route-reset', (await page.locator('#rsResult').inner_text()).strip() == '')
        await page.evaluate('history.back()')
        await page.wait_for_timeout(400)
        ok('route-back-close', 'routeOpen' not in (await page.locator('body').get_attribute('class')) and await page.evaluate('history.state === null'))

        await page.click('#toggle')
        await page.wait_for_timeout(300)
        ok('panel-open', 'open' in (await page.locator('#panel').get_attribute('class')))
        help_pos = await page.evaluate('''() => {
            const h = document.getElementById('helpBtn').getBoundingClientRect();
            const feet = [...document.querySelectorAll('.foot')].map(e => e.getBoundingClientRect());
            return {help: h.top, foot: Math.max(...feet.map(f => f.bottom)), visible: !!document.getElementById('helpBtn').offsetParent};
        }''')
        ok('help-btn-bottom', help_pos['visible'] and help_pos['help'] >= help_pos['foot'] - 1, str(help_pos))
        actions_pos = await page.evaluate('''() => {
            const help = document.getElementById('helpBtn').getBoundingClientRect();
            const meet = document.getElementById('meetBtn').getBoundingClientRect();
            const upd = document.getElementById('menuUpdateBtn').getBoundingClientRect();
            const scroll = document.querySelector('#panel .scroll');
            return {meet: meet.top, help: help.bottom, upd: upd.top, last: scroll.lastElementChild && scroll.lastElementChild.id,
                    visible: !!document.getElementById('meetBtn').offsetParent && !!document.getElementById('menuUpdateBtn').offsetParent};
        }''')
        ok('menu-actions-bottom', actions_pos['visible'] and actions_pos['meet'] >= actions_pos['help'] - 1 and actions_pos['upd'] > actions_pos['meet'] and actions_pos['last'] == 'panelActions', str(actions_pos))
        await page.evaluate('''() => { window.__updateChecks = 0; window.AndroidBridge = { checkUpdate: () => { window.__updateChecks++; } }; }''')
        await page.click('#menuUpdateBtn')
        await page.wait_for_timeout(150)
        ok('menu-update-button', await page.locator('#menuUpdateBtn').is_visible() and await page.evaluate('window.__updateChecks') == 1)
        await page.click('#helpBtn')
        await page.wait_for_timeout(300)
        ok('help-open', await page.locator('#helpOverlay').is_visible())
        await page.click('#checkUpdateBtn')
        await page.wait_for_timeout(150)
        ok('help-update-button', await page.evaluate('window.__updateChecks') == 2)
        await page.evaluate('history.back()')
        await page.wait_for_timeout(350)
        ok('help-back-panel', not await page.locator('#helpOverlay').is_visible() and 'open' in (await page.locator('#panel').get_attribute('class')))
        await page.evaluate('history.back()')
        await page.wait_for_timeout(350)
        ok('panel-back-close', 'open' not in (await page.locator('#panel').get_attribute('class')) and await page.evaluate('history.state === null'))
        await page.click('#toggle')
        await page.wait_for_timeout(300)
        await page.click('#meetBtn')
        await page.wait_for_timeout(700)
        ok('meet-frame-visible', await page.locator('#meetFrameWrap').is_visible())
        frame = page.frame_locator('#meetFrame')
        await frame.locator('#meetExampleBtn').click()
        await page.wait_for_timeout(300)
        await frame.locator('#meetFindBtn').click()
        await page.wait_for_timeout(900)
        meet_text = await frame.locator('#meetResult').inner_text()
        ok('meet-result', 'Лучшее место' in meet_text and 'Кропоткинская' in meet_text, meet_text[:160])
        if shot_dir:
            await page.screenshot(path=str(Path(shot_dir) / 'meet.png'))
        await frame.locator('#meetClose').click()
        await page.wait_for_timeout(300)
        ok('meet-close', not await page.locator('#meetFrameWrap').is_visible())

        await page.evaluate('''() => { window.__pickStop = STOPS_DATA[0]; selectStop(window.__pickStop[0]); }''')
        await page.wait_for_timeout(350)
        ok('stop-route-button', await page.locator('#boardRouteBtn').is_visible() and 'open' in (await page.locator('#panel').get_attribute('class')))
        ok('stop-route-button-label', 'Начать маршрут отсюда' in (await page.locator('#boardRouteBtn').inner_text()).strip())
        stop_btn_pos = await page.evaluate('''() => {
            const b = document.getElementById('boardRouteBtn').getBoundingClientRect();
            const t = document.getElementById('board').getBoundingClientRect();
            return {btnBottom: b.bottom, boardTop: t.top, visible: !!document.getElementById('boardRouteBtn').offsetParent};
        }''')
        ok('stop-route-button-top', stop_btn_pos['visible'] and stop_btn_pos['btnBottom'] <= stop_btn_pos['boardTop'] + 1, str(stop_btn_pos))
        picked = await page.evaluate('''() => { const s = window.__pickStop; return {name: s[1], lat: s[2], lon: s[3]}; }''')
        await page.click('#boardRouteBtn')
        await page.wait_for_timeout(450)
        stop_route = await page.evaluate('''() => ({
            open: document.body.classList.contains('routeOpen'),
            from: document.getElementById('rsFrom').value,
            panel: document.getElementById('panel').classList.contains('open')
        })''')
        ok('stop-route-open', stop_route['open'] and not stop_route['panel'] and picked['name'] in stop_route['from'], str(stop_route))
        await page.evaluate('history.back()')
        await page.wait_for_timeout(350)
        ok('stop-route-closed', 'routeOpen' not in (await page.locator('body').get_attribute('class')))
        await page.evaluate('''() => { window.__pickStop2 = STOPS_DATA[1]; selectStop(window.__pickStop2[0]); }''')
        await page.wait_for_timeout(350)
        dest_label = (await page.locator('#boardRouteBtn').inner_text()).strip()
        ok('stop-route-dest-label', 'Маршрут сюда' in dest_label, dest_label)
        picked2 = await page.evaluate('''() => { const s = window.__pickStop2; return {name: s[1]}; }''')
        await page.click('#boardRouteBtn')
        await page.wait_for_timeout(350)
        dest_route = await page.evaluate('''() => ({
            open: document.body.classList.contains('routeOpen'),
            from: document.getElementById('rsFrom').value,
            to: document.getElementById('rsTo').value
        })''')
        ok('stop-route-dest-sets-to', dest_route['open'] and picked['name'] in dest_route['from'] and picked2['name'] in dest_route['to'], str(dest_route))
        await page.evaluate('() => RouteUI.resetAll()')
        ok('no-page-errors', not errors, '; '.join(errors[:3]))
        await browser.close()

    for name, passed, detail in checks:
        print(('PASS' if passed else 'FAIL') + ' ' + name + ((' :: ' + detail) if detail and not passed else ''))
    print(f'SMOKE_OK {len(checks)} checks')
    return True

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--base-url', default='http://127.0.0.1:8765')
    ap.add_argument('--shots', default=None)
    a = ap.parse_args()
    try:
        asyncio.run(run(a.base_url.rstrip('/'), a.shots))
    except Exception as e:
        print('SMOKE_FAIL', repr(e))
        sys.exit(1)

if __name__ == '__main__':
    main()
