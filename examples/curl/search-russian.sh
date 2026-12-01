#!/usr/bin/env bash
# Search Yandex in Russian for a city with the ScrapeBadger Yandex Scraper API.
# A Russian query with `lang=ru` and `lr=213` (Moscow), so results are the ones Yandex
# ranks for Moscow.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-russian.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yandex/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=кофемашина' \
  --data-urlencode 'domain=tr' \
  --data-urlencode 'lang=ru' \
  --data-urlencode 'lr=213'
