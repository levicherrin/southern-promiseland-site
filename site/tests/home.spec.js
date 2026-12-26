import { expect, test } from '@playwright/test';

test.beforeEach(async ({ page }) => { await page.goto('./'); });

test('fits the screen and shows the key facts', async ({ page }, info) => {
  await expect(page.getByRole('heading', { level: 1 })).toBeVisible();
  await expect(page.getByText('Free with a paying adult')).toBeVisible();
  const overflow = await page.evaluate(() => document.documentElement.scrollWidth - innerWidth);
  expect(overflow).toBeLessThanOrEqual(0);
  await page.evaluate(() => document.fonts.ready);
  expect(await page.evaluate(() => document.fonts.check('900 20px "Londrina Solid"'))).toBe(true);
  await page.screenshot({ path: `screenshots/${info.project.name}.png`, fullPage: true });
});

test('the maze can be walked with the keyboard', async ({ page }) => {
  const walker = page.locator('#walker');
  const start = await walker.getAttribute('style');
  await walker.focus();
  for (const key of ['ArrowRight', 'ArrowDown']) await page.keyboard.press(key);
  expect(await walker.getAttribute('style')).not.toBe(start);
});

test('the form says nothing was sent while no endpoint is set', async ({ page }) => {
  await page.getByLabel('Your name').fill('Test');
  await page.getByLabel('Email').fill('test@example.com');
  await page.getByLabel('Your question').fill('Hello');
  await page.getByRole('button', { name: 'Send question' }).click();
  await expect(page.locator('#contact-status')).toContainText('nothing was sent');
});
