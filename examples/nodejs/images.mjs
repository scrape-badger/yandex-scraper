// Search Yandex Images with the ScrapeBadger Yandex Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/images.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/images-search

const params = new URLSearchParams({
  query: 'northern lights',
  domain: 'tr',
});

const response = await fetch(`https://scrapebadger.com/v1/yandex/images/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
