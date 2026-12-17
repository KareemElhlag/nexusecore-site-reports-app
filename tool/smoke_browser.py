#!/usr/bin/env python3
"""Compile web against the loopback fixture, then exercise the RTL flow with Chrome.
Optional: M5_SCREENSHOTS=/path/to/directory; CHROME=/path/to/google-chrome.
"""
import os,re,sys,threading
from pathlib import Path
from smoke_gateway import start
from playwright.sync_api import sync_playwright,expect

shots = Path(os.environ.get("M5_SCREENSHOTS", "build/smoke-screenshots"))
shots.mkdir(parents=True, exist_ok=True)
with start(Path('build/web'),0) as server:
    t=threading.Thread(target=server.serve_forever,daemon=True);t.start()
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.getenv('CHROME','/usr/bin/google-chrome'),args=['--no-sandbox'])
        page=b.new_page(viewport={'width':390,'height':844},device_scale_factor=1)
        errors=[]
        page.on('pageerror',lambda e: errors.append(str(e)))
        base=f'http://127.0.0.1:{server.server_port}'
        page.goto(base+'/')
        page.set_default_timeout(5500)
        def semantics():
            placeholder=page.locator('flt-semantics-placeholder')
            placeholder.wait_for(state='attached',timeout=12000)
            placeholder.evaluate('el => el.click()')
        def type_text(name,value):
            page.get_by_role('textbox',name=name).click(); page.wait_for_timeout(250); page.keyboard.type(value,delay=55)
        def button(name): return page.get_by_role('button',name=name,exact=True)
        def scroll_to(locator):
            page.mouse.move(170,620)
            for _ in range(8):
                if locator.is_visible(): return
                page.mouse.wheel(0,400); page.wait_for_timeout(200)
            expect(locator).to_be_visible()
        try:
            semantics()
            expect(button('دخول')).to_be_visible();page.screenshot(path=shots/'m5-login-ar.png')
            button('English').click(); expect(button('Sign in')).to_be_visible();page.screenshot(path=shots/'m5-login-en.png')
            button('العربية').click(); expect(button('دخول')).to_be_visible()
            type_text('اسم المستخدم','engineer'); type_text('كلمة المرور','fixture-password'); button('دخول').click()
            expect(button('تقرير جديد')).to_be_visible(); page.wait_for_timeout(800);page.screenshot(path=shots/'m5-home-ar.png')
            button('تقرير جديد').click(); expect(page.get_by_role('textbox',name='عدد العمال')).to_be_visible()
            page.get_by_role('button',name=re.compile(r'المشروع.*اختر المشروع')).click()
            page.get_by_role('menuitem',name='برج النخيل',exact=True).click()
            type_text(re.compile('اكتب وصف يوم العمل'),'Test site activity with a crew of 12')
            button('اقتراح مسودة بالذكاء الاصطناعي').click()
            button('تأكيد').click()
            expect(page.get_by_text('تحقّق من هذا الحقل')).to_be_visible()
            page.screenshot(path=shots/'m5-ai-review-ar.png')
            check=page.get_by_role('checkbox',name='راجعت بيانات الاقتراح')
            scroll_to(check); check.click()
            page.request.post(base+'/__fixture/network',data={'online':False})
            button('إرسال للمراجعة').click(); button('إرسال للمراجعة').last.click()
            expect(button('تقرير جديد')).to_be_visible(); expect(page.get_by_text(re.compile('بانتظار الإرسال'))).to_be_visible()
            assert page.request.get(base+'/__fixture/state').json()['data']['writes']==[]
            page.reload(); semantics()
            expect(page.get_by_text(re.compile('بانتظار الإرسال'))).to_be_visible()
            page.screenshot(path=shots/'m5-queued-ar.png')
            page.request.post(base+'/__fixture/network',data={'online':True})
            page.get_by_text(re.compile('بانتظار الإرسال')).click()
            button('حاول المزامنة الآن').click()
            for _ in range(24):
                if page.request.get(base+'/__fixture/state').json()['data']['writes']==['create','submit']: break
                page.wait_for_timeout(110)
            state=page.request.get(base+'/__fixture/state').json()['data']
            assert state['writes']==['create','submit'],state
            row=list(state['reports'].values())[0]['report']
            assert (row['status'],row['manpowerCount'])==('Submitted',12)
            assert not errors,errors
            print('PASS: Arabic login, English switch, AI editor + review, offline queue survives reload, reconnect submits once')
        except Exception:
            page.screenshot(path=shots/'m5-e2e-debug.png');print(page.locator('body').aria_snapshot()[:10000]);print('page errors:',errors)
            raise
        b.close()
    server.shutdown(); t.join()
