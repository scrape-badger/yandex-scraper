"""Search Yandex in Russian for a city with the ScrapeBadger Yandex Scraper API.

A Russian query with `lang=ru` and `lr=213` (Moscow), so results are the ones Yandex
ranks for Moscow.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-russian.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/yandex/search",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "кофемашина",
        "domain": "tr",
        "lang": "ru",
        "lr": 213,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
