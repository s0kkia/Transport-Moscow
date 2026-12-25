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
        ok('app-version', data['version'] == '4.0', str(data))
        ok('station-dots', await page.locator('.mstation-dot').count() == 239)
        ok('surface-mode-initial', 'metro-mode' not in (await page.locator('#map').get_attribute('class')))
        ok('nearbar-visible-initial', await page.locator('#nearBar').is_visible())

        await page.click('#layerToggle')
        await page.wait_for_timeout(1300)
        ok('metro-mode', 'metro-mode' in (await page.locator('#map').get_attribute('class')))
        ok('metro-lines', await page.locator('.leaflet-metroLines-pane path').count() > 20, str(await page.locator('.leaflet-metroLines-pane path').count()))
        ok('nearbar-hidden-metro', not await page.locator('#nearBar').is_visible())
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
        await page.wait_for_timeout(1400)
        result_text = await page.locator('#rsResult').inner_text()
        ok('route-summary', '23' in result_text and '1 пересадка' in result_text and '118 м' in result_text, result_text[:220])
        ok('route-legs', await page.locator('.rleg').count() == 3, str(await page.locator('.rleg').count()))
        ok('route-lines', await page.locator('.leaflet-overlay-pane path').count() >= 4)
        sheet_h = await page.locator('#routeSheet').evaluate('el => el.getBoundingClientRect().height')
        ok('sheet-height', 250 <= sheet_h <= 700, str(sheet_h))
        if shot_dir:
            await page.screenshot(path=str(Path(shot_dir) / 'route.png'))

        await page.click('#rsClear')
        await page.wait_for_timeout(200)
        ok('route-reset', (await page.locator('#rsResult').inner_text()).strip() == '')
        await page.click('#rsClose')
        await page.wait_for_timeout(300)
        ok('route-close', 'routeOpen' not in (await page.locator('body').get_attribute('class')))

        await page.click('#toggle')
        await page.wait_for_timeout(300)
        ok('panel-open', 'open' in (await page.locator('#panel').get_attribute('class')))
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
