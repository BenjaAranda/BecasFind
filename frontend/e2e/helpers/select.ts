import { expect, type Page } from '@playwright/test';

/** Elige una opción en una lista desplegable propia (Select), nombrada por su etiqueta. */
export async function choose(page: Page, label: string, option: string) {
  const box = page.getByRole('combobox', { name: label, exact: true });
  await box.click();
  await page.getByRole('listbox', { name: label, exact: true }).getByRole('option', { name: option, exact: true }).click();
  await expect(box).toContainText(option);
}

/** Textos de las opciones de una lista desplegable propia, abriéndola y cerrándola. */
export async function optionTexts(page: Page, label: string) {
  const box = page.getByRole('combobox', { name: label, exact: true });
  await box.click();
  const texts = await page.getByRole('listbox', { name: label, exact: true }).getByRole('option').allTextContents();
  await box.press('Escape');
  return texts;
}
