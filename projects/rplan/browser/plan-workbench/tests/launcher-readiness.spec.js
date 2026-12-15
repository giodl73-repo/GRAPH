import {test, expect} from '@playwright/test';
import {readFile} from 'node:fs/promises';

test('embedded plan inspector reports failure and readiness and restores the reset export', async ({page}) => {
 await page.setViewportSize({width:390, height:844});
 await page.route('**/rplan-embed', route => route.fulfill({
  contentType:'text/html',
  body:`<output id="engine"></output><iframe title="RPLAN" style="width:100%"></iframe>
  <script>
   const frame=document.querySelector('iframe');
   window.addEventListener('message', event => {
    if(event.source===frame.contentWindow && event.origin===location.origin &&
       event.data?.type==='portfolio.workbench.status.v1' && event.data.project==='RPLAN'){
     document.querySelector('#engine').textContent=event.data.state;
    }
   });
   frame.src='./';
  </script>`,
 }));
 const wasm='**/pkg/rplan_plan_workbench_bg.wasm';
 await page.route(wasm, route => route.fulfill({status:503}));
 await page.goto('./rplan-embed');
 const engine=page.locator('#engine');
 const frame=page.frameLocator('iframe');
 await expect(engine).toHaveText('error');
 await expect(frame.locator('#accepted-report')).toBeDisabled();

 await page.unroute(wasm);
 await frame.locator('#retry').press('Enter');
 await expect(engine).toHaveText('ready');
 const download=async()=>{
  const button=frame.locator('#accepted-report');
  await expect(button).toBeEnabled();
  const pending=page.waitForEvent('download');
  await button.press('Enter');
  return readFile(await (await pending).path(),'utf8');
 };
 const original=await download();
 const report=JSON.parse(original);
 expect(report.kind).toBe('report');
 await expect(frame.locator('#result-summary')).toContainText('Native audit result: pass.');
 const draft=await frame.locator('#editor').inputValue();
 await frame.locator('#editor').fill('{broken');
 await frame.locator('#run').press('Enter');
 await expect(frame.locator('#status')).toContainText('Accepted report retained');
 expect(await download()).toBe(original);
 await expect(engine).toHaveText('ready');
 await frame.locator('#editor').fill(draft);
 await frame.locator('#run').press('Enter');
 await expect(frame.locator('#status')).toContainText('Rust report accepted');
 expect(await download()).toBe(original);
});
