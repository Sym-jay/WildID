import { expect, test } from '@playwright/test';
import { openAsGuest } from './helpers';

test.beforeEach(async ({ page }) => {
  await openAsGuest(page);
  await page.getByRole('tab', { name: 'Profile' }).click();
});

test('help gives photo tips and explains each result', async ({ page }) => {
  await page.getByRole('button', { name: /Help and photo tips/ }).click();
  await expect(page.getByRole('heading', { name: 'Take a good photo' })).toBeVisible();
  await expect(page.getByText('Get the whole animal in the photo, head to tail.')).toBeVisible();
  await expect(page.getByRole('heading', { name: 'What the result means' })).toBeVisible();
  await expect(page.getByText('Release it alive if you can. Catching, keeping or selling this species is an offence.')).toBeVisible();
  // The old screen had FAQ, Privacy and Terms buttons that did nothing.
  await expect(page.getByText('FAQ')).toHaveCount(0);
});

test('about says what WildID does, its limits and who made it', async ({ page }) => {
  await page.getByRole('button', { name: /About WildID/ }).click();
  await expect(page.getByText(/^WildID tells you, from a photo/)).toBeVisible();
  await expect(page.getByText('WildID can be wrong.', { exact: false })).toBeVisible();
  await expect(page.getByText('Zoological Survey of India')).toBeVisible();
  await expect(page.getByRole('button', { name: 'Visit the ZSI website' })).toBeVisible();
  await expect(page.getByText('Marine Species Identifier')).toHaveCount(0);

  // Creative Commons photos need a visible credit and licence.
  await page.getByRole('button', { name: 'Photo credits' }).click();
  await expect(page.getByText('Ewout Knoester').first()).toBeVisible();
  await expect(page.getByRole('button', { name: 'CC BY-SA 4.0' }).first()).toBeVisible();
});
