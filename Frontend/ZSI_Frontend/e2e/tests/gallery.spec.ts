import { expect, test } from '@playwright/test';
import { identifyPhoto, openAsGuest, photo } from './helpers';

// The browser reports Kochi as the phone's position.
test.use({ geolocation: { latitude: 9.96, longitude: 76.27 }, permissions: ['geolocation'] });

const kochi = /9\.96° N, 76\.27° E/;

test('a gallery photo gets a place and date only when the person gives them', async ({ page }, info) => {
  await openAsGuest(page);
  const chooser = page.waitForEvent('filechooser');
  await page.getByRole('button', { name: 'Choose from gallery' }).click();
  await (await chooser).setFiles(photo);
  await expect(page.getByText(/^SCHEDULE I\. PROTECTED\. DO NOT KEEP\./).first()).toBeVisible();

  const here = page.getByRole('button', { name: 'I am still there' });
  const setDate = page.getByRole('button', { name: 'Set date' });
  await page.mouse.move(180, 400);
  await page.mouse.wheel(0, 600);
  await expect(here).toBeVisible();
  await expect(page.getByText('No location saved').first()).toBeVisible();
  await expect(page.getByText('Date not known').first()).toBeVisible();
  await expect(page.getByText(kochi)).toHaveCount(0);
  await page.screenshot({ path: info.outputPath('gallery.png') });

  await here.click();
  await expect(page.getByText(kochi).first()).toBeVisible();
  await expect(here).toHaveCount(0);

  await setDate.click();
  await page.getByRole('button', { name: 'OK' }).click();
  await expect(page.getByRole('radio', { name: 'AM' })).toBeVisible();
  await page.getByRole('button', { name: 'OK' }).click();
  await expect(setDate).toHaveCount(0);
  await expect(page.getByText('Date not known')).toHaveCount(0);
  await page.screenshot({ path: info.outputPath('done.png') });
});

test('a camera photo still gets the current place by itself', async ({ page }) => {
  await openAsGuest(page);
  await identifyPhoto(page);
  await page.mouse.move(180, 400);
  await page.mouse.wheel(0, 600);
  await expect(page.getByText(kochi).first()).toBeVisible();
  await expect(page.getByRole('button', { name: 'I am still there' })).toHaveCount(0);
});
