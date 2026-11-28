// Tira os prints do Workspace e do Seo nos sites publicados (sem conta Google, sem dados pessoais)
// e guarda em docs/prints/. Roda no GitHub Actions: .github/workflows/prints.yml
import { chromium } from 'playwright';
import { mkdirSync } from 'node:fs';

const BASE = 'https://joaogabrielmontinirossi-sys.github.io/';
const OUT = 'docs/prints/';
mkdirSync(OUT, { recursive: true });

const browser = await chromium.launch();
async function shot(url, file, { width = 1280, height = 800, mobile = false, full = false, before } = {}) {
  const ctx = await browser.newContext({ viewport: { width, height }, deviceScaleFactor: mobile ? 2 : 1, isMobile: mobile, hasTouch: mobile, locale: 'pt-BR', colorScheme: 'dark' });
  const page = await ctx.newPage();
  await page.goto(url, { waitUntil: 'networkidle' });
  if (before) await before(page);
  await page.waitForTimeout(1500);
  await page.screenshot({ path: OUT + file, fullPage: full });
  console.log('ok', file);
  await ctx.close();
}

// Workspace: espera a lista de apps chegar do GitHub
const ws = async (page) => { await page.waitForSelector('#all-grid .card', { timeout: 30000 }).catch(() => {}); };
await shot(BASE + 'workspace/', 'workspace.png', { before: ws });
await shot(BASE + 'workspace/', 'workspace-apps.png', { before: async (p) => { await ws(p); await p.evaluate(() => { const t = document.querySelector('.tools'); scrollTo(0, t.getBoundingClientRect().top + scrollY - 70); }); } });
await shot(BASE + 'workspace/', 'workspace-celular.png', { width: 390, height: 844, mobile: true, before: ws });
// modo Trabalho (a troca só muda a escolha guardada no navegador desta captura)
await shot(BASE + 'workspace/', 'workspace-trabalho.png', { before: async (p) => { await p.evaluate(() => localStorage.setItem('ws-modo', 'trabalho')); await p.reload({ waitUntil: 'networkidle' }); await ws(p); } });
// Seo: versão web do plugin
// com o exemplo carregado, para mostrar a análise
const exemplo = async (p) => { const b = p.getByText('Carregar exemplo', { exact: false }).first(); if (await b.count()) { await b.click(); await p.waitForTimeout(800); await p.evaluate(() => scrollTo(0, 0)); } };
await shot(BASE + 'Seo/', 'seo.png', { before: exemplo });
await shot(BASE + 'Seo/', 'seo-celular.png', { width: 390, height: 844, mobile: true, before: exemplo });

await browser.close();
