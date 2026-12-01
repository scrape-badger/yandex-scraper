// Search Yandex in Russian for a city with the ScrapeBadger Yandex Scraper API.
//
// A Russian query with `lang=ru` and `lr=213` (Moscow), so results are the ones Yandex
// ranks for Moscow.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-russian.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/search

const params = new URLSearchParams({
  query: 'кофемашина',
  domain: 'tr',
  lang: 'ru',
  lr: '213',
});

const response = await fetch(`https://scrapebadger.com/v1/yandex/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
