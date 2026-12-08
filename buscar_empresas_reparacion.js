const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({ 
    headless: false,
    args: ['--start-maximized']
  });
  const context = await browser.newContext({
    viewport: null,
    userAgent: 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    locale: 'es-ES',
    timezoneId: 'Europe/Madrid',
  });
  const page = await context.newPage();

  try {
    console.log('🔍 Buscando en DuckDuckGo: reparación motosierras motocultores desbrozadoras cerca Zaragoza...');
    await page.goto('https://duckduckgo.com/', { 
      waitUntil: 'domcontentloaded', 
      timeout: 30000 
    });

    // Esperar campo de búsqueda de DuckDuckGo
    await page.waitForSelector('input[name="q"]', { timeout: 10000 });
    console.log('✅ Campo de búsqueda de DuckDuckGo encontrado');

    await page.click('input[name="q"]');
    await page.fill('input[name="q"]', 'reparación motosierras motocultores desbrozadoras cerca de Zaragoza provincia');
    await page.press('input[name="q"]', 'Enter');

    console.log('⏳ Esperando resultados...');
    await page.waitForTimeout(5000);

    console.log('📸 Tomando captura de pantalla...');
    await page.screenshot({ path: 'resultados_ddg.png', fullPage: true });

    // Extraer resultados de búsqueda
    const resultados = await page.evaluate(() => {
      const nombres = new Set();
      const selectores = [
        '.result__title',
        'h2',
        '.result__a',
      ];
      for (const sel of selectores) {
        const els = document.querySelectorAll(sel);
        els.forEach(el => {
          const texto = el.innerText.trim();
          if (texto && texto.length > 3 && texto.length < 120) {
            nombres.add(texto);
          }
        });
      }
      return Array.from(nombres).slice(0, 30);
    });

    console.log('\n🏢 Resultados encontrados:');
    if (resultados.length === 0) {
      console.log('   (no se extrajeron automáticamente, revisa la captura)');
    } else {
      resultados.forEach((r, i) => console.log(`  ${i + 1}. ${r}`));
    }

    console.log('\n💾 Captura guardada como: resultados_ddg.png');
    console.log('\n⚠️  Filtra manualmente:');
    console.log('   - Excluir Zaragoza ciudad');
    console.log('   - Radio ~100 km alrededor de Zaragoza');
    console.log('   - Verificar que reparan motosierras, motocultores, desbrozadoras');

    console.log('\n⏳ Cerrando navegador en 20 segundos...');
    await page.waitForTimeout(20000);

  } catch (err) {
    console.error('❌ Error:', err.message);
    try { await page.screenshot({ path: 'error_ddg.png', fullPage: true }); } catch (e2) {}
  } finally {
    await browser.close();
  }
})();
