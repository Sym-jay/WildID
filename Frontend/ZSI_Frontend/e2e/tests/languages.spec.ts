import { expect, test } from '@playwright/test';
import fs from 'node:fs';
import path from 'node:path';
import { photo } from './helpers';

// The app follows the phone's language. On the web that is the browser's,
// so each test opens the app as a Malayalam, Tamil or Hindi phone.
const arb = (lang: string): Record<string, string> =>
  JSON.parse(fs.readFileSync(path.join(__dirname, '..', '..', 'lib', 'l10n', `app_${lang}.arb`), 'utf8'));
const oneLine = (s: string) => s.replace(/\n/g, ' ');

for (const [lang, locale] of [['ml', 'ml-IN'], ['ta', 'ta-IN'], ['hi', 'hi-IN']] as const) {
  test.describe(`in ${locale}`, () => {
    test.use({ locale });

    test('identify, verdict and report details are translated', async ({ page }, info) => {
      // Layout is the same at every size we test; one phone is enough here.
      test.skip(info.project.name !== 'pixel7-light', 'one phone size is enough');
      const t = arb(lang);
      const shot = async (name: string) =>
        page.screenshot({ path: info.outputPath(`${lang}-${name}.png`) });

      await page.goto('/');
      await page.getByRole('button', { name: t.continueAsGuest }).click();
      await expect(page.getByRole('heading', { name: oneLine(t.homeHeadline) })).toBeVisible();
      await expect(page.getByRole('tab', { name: t.navIdentify })).toBeVisible();
      await shot('home');

      const chooser = page.waitForEvent('filechooser');
      await page.getByRole('button', { name: t.takePhoto }).click();
      await (await chooser).setFiles(photo);
      await expect(page.getByText(`${t.schedIEyebrow}. ${oneLine(t.schedIHeadline)} ${t.schedIBody}`).first()).toBeVisible();
      await expect(page.getByText(t.demoNote).first()).toBeVisible();
      await shot('result');

      await page.getByRole('button', { name: t.addDetailsForZsi }).click();
      await expect(page.getByRole('heading', { name: t.reportDetails })).toBeVisible();
      await page.getByRole('checkbox', { name: t.placeLandingCentre }).click();
      await page.getByRole('button', { name: t.conditionAlive }).click();
      await shot('details');
      await page.getByRole('button', { name: t.saveDetails }).click();
      await expect(page.getByRole('button', { name: t.editReportDetails })).toBeVisible();

      await page.getByRole('button', { name: t.back }).first().click();
      // The saved place shows in the reader's language, though stored in English.
      await expect(page.getByText(new RegExp(t.placeLandingCentre)).first()).toBeVisible();
      await page.getByRole('tab', { name: t.navProfile }).click();
      await expect(page.getByRole('button', { name: new RegExp(t.language) })).toBeVisible();
      await shot('profile');
    });
  });
}
