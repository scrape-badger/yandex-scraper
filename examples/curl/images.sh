#!/usr/bin/env bash
# Search Yandex Images with the ScrapeBadger Yandex Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/images.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/images-search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/yandex/images/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=northern lights' \
  --data-urlencode 'domain=tr'
