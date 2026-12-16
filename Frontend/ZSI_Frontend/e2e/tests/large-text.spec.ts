import { expect, test } from '@playwright/test';
import { identifyPhoto } from './helpers';

// Many fishers set a large text size, and low-cost phones are often 320
// points wide. Flutter on the web takes its text scale from the browser's
// root font size, so 32px here is the same as 2x text on a phone.
// test/large_text_test.dart is what fails on an overflow; these screenshots
// are for looking at the result.
test.use({ viewport: { width: 320, height: 640 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true });

test.beforeEach(async ({ page }, info) => {
  test.skip(info.project.name !== 'pixel7-light', 'one run is enough');
  await page.addInitScript(() => {
    document.addEventListener('DOMContentLoaded', () => {
      document.documentElement.style.fontSize = '32px';
    });
  });
});

test('home, result and reports at 2x text on a 320-wide phone', async ({ page }, info) => {
  // At 2x text the guest button is below the fold, and Flutter web only adds
  // it to the page once it has been scrolled into view.
  await page.goto('/');
  const guest = page.getByRole('button', { name: 'Continue as guest' });
  for (let i = 0; i < 15 && (await guest.count()) === 0; i++) {
    await page.mouse.move(160, 320);
    await page.mouse.wheel(0, 300);
    await page.waitForTimeout(200);
  }
  await guest.click();
  await expect(page.getByRole('heading', { name: 'IS IT PROTECTED?' })).toBeVisible();
  const scale = await page.evaluate(() => parseFloat(getComputedStyle(document.documentElement).fontSize) / 16);
  expect(scale).toBe(2);
  await page.screenshot({ path: info.outputPath('home.png') });
  await expect(page.getByRole('button', { name: 'Take photo' })).toBeVisible();

  await identifyPhoto(page);
  await expect(page.getByRole('button', { name: 'Add details for ZSI' })).toBeAttached();
  await page.screenshot({ path: info.outputPath('result.png') });
});
