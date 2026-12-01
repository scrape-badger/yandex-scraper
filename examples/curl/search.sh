#!/usr/bin/env bash
# Search Yandex with the ScrapeBadger Yandex Scraper API.
# This example uses `domain=com`, Yandex's international English search.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yandex/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=best laptops for students' \
  --data-urlencode 'domain=com' \
  --data-urlencode 'lang=en'
