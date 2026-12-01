#!/usr/bin/env bash
# Reverse image search with the ScrapeBadger Yandex Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reverse-image.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/images-reverse

curl -sS --max-time 180 -G "https://scrapebadger.com/v1/yandex/images/reverse" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'image_url=https://www.gstatic.com/webp/gallery/1.jpg' \
  --data-urlencode 'domain=tr'
