import { expect, test, type Locator } from '@playwright/test';
import fs from 'node:fs';
import path from 'node:path';
import { photo } from './helpers';

// The app follows the phone's language. On the web that is the browser's,
// so each test opens the app as a Malayalam, Tamil or Hindi phone.
const arb = (lang: string): Record<string, string> =>
  JSON.parse(fs.readFileSync(path.join(__dirname, '..', '..', 'lib', 'l10n', `app_${lang}.arb`), 'utf8'));
const oneLine = (s: string) => s.replace(/\n/g, ' ');

/** Close a bottom sheet; the first Escape is sometimes missed while it opens. */
async function closeSheet(inSheet: Locator) {
  await expect(async () => {
    await inSheet.page().keyboard.press('Escape');
    await expect(inSheet).toHaveCount(0, { timeout: 2000 });
  }).toPass();
}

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
    test('history, review, species and sign-up screens are translated', async ({ page }, info) => {
      test.skip(info.project.name !== 'pixel7-light', 'one phone size is enough');
      const t = arb(lang);
      const shot = async (name: string) =>
        page.screenshot({ path: info.outputPath(`${lang}-${name}.png`) });
      const startsWith = (s: string) => new RegExp('^' + s.split('{')[0].trim());

      await page.goto('/');
      await page.getByRole('button', { name: t.continueAsGuest }).click();
      const chooser = page.waitForEvent('filechooser');
      await page.getByRole('button', { name: t.takePhoto }).click();
      await (await chooser).setFiles(photo);
      await expect(page.getByText(t.demoNote).first()).toBeVisible();
      await page.getByRole('button', { name: t.back }).first().click();

      await page.getByRole('tab', { name: t.navHistory }).click();
      await expect(page.getByRole('heading', { name: t.historyTitle })).toBeVisible();
      await expect(page.getByRole('checkbox', { name: t.filterAll.replace('{count}', '1') })).toBeVisible();
      await shot('history');
      // Species names stay as they are in the species list.
      await page.getByRole('button', { name: /^Reef Manta Ray/ }).first().click();
      await expect(page.getByText(t.notReviewedYet).first()).toBeVisible();
      await expect(page.getByRole('button', { name: t.deleteReport })).toBeVisible();
      await shot('history-sheet');
      await closeSheet(page.getByRole('button', { name: t.deleteReport }));

      await page.getByRole('tab', { name: t.navProfile }).click();
      await page.getByRole('button', { name: new RegExp(t.expertQueue) }).click();
      await expect(page.getByRole('heading', { name: t.expertReview })).toBeVisible();
      await page.getByRole('button', { name: /^Reef Manta Ray/ }).first().click();
      await expect(page.getByRole('button', { name: t.confirmSpecies })).toBeVisible();
      await expect(page.getByText(startsWith(t.howSure)).first()).toBeVisible();
      await shot('review');
      await closeSheet(page.getByRole('button', { name: t.confirmSpecies }));
      // Flutter's own back arrow, named by Flutter's translations, not ours.
      await page.getByRole('button').first().click();

      await page.getByRole('tab', { name: t.navSpecies }).click();
      await expect(page.getByRole('heading', { name: t.protectedSpecies })).toBeVisible();
      await expect(page.getByRole('checkbox', { name: startsWith(t.scheduleICount) })).toBeVisible();
      await shot('species');
      await page.getByText('Bowmouth Guitarfish').first().click();
      await expect(page.getByText(t.detailSchedI).first()).toBeVisible();
      await expect(page.getByRole('button', { name: t.seeOnIucn })).toBeVisible();
      await shot('species-detail');
      await page.getByRole('button').first().click();

      await page.getByRole('tab', { name: t.navProfile }).click();
      await page.getByRole('button', { name: t.signInOrCreate }).click();
      await page.getByRole('button', { name: t.createAccount }).click();
      await page.getByRole('button', { name: t.createAccount }).last().click();
      await expect(page.getByText(t.enterEmail).first()).toBeVisible();
      await expect(page.getByText(t.enterMobile).first()).toBeVisible();
      await shot('sign-up');
      await page.getByRole('button', { name: t.haveAccount }).click();

      await page.getByRole('button', { name: t.signInWithSms }).click();
      await page.getByRole('button', { name: t.sendCode }).click();
      await expect(page.getByText(t.enterMobile).first()).toBeVisible();
      await shot('sms');
    });
    test('help and about are translated', async ({ page }, info) => {
      test.skip(info.project.name !== 'pixel7-light', 'one phone size is enough');
      const t = arb(lang);
      const shot = async (name: string) =>
        page.screenshot({ path: info.outputPath(`${lang}-${name}.png`) });

      await page.goto('/');
      await page.getByRole('button', { name: t.continueAsGuest }).click();
      await page.getByRole('tab', { name: t.navProfile }).click();
      await page.getByRole('button', { name: new RegExp(t.helpAndTips) }).click();
      await expect(page.getByRole('heading', { name: t.helpPhotoTitle })).toBeVisible();
      await expect(page.getByText(t.helpTipSafe)).toBeVisible();
      await shot('help');
      await page.getByRole('button').first().click();

      await page.getByRole('button', { name: new RegExp(t.aboutWildid) }).click();
      await expect(page.getByText(t.aboutCaution)).toBeVisible();
      await expect(page.getByRole('button', { name: t.aboutVisitZsi })).toBeVisible();
      await shot('about');
    });
  });
}
