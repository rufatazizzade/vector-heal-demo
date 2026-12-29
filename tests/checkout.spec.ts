import { expect, test } from '@playwright/test';

test('checkout flow', async ({ page }) => {
  await page.goto('/');

  await page.getByLabel('Work email').fill('alex@acme.dev');
  await page.getByRole('button', { name: 'Continue to payment' }).click();

  await expect(page.getByRole('status')).toContainText('Order confirmed');
});
