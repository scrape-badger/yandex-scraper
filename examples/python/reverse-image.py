"""Reverse image search with the ScrapeBadger Yandex Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/reverse-image.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/yandex/images-reverse
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/yandex/images/reverse",
    headers={"X-API-Key": API_KEY},
    params={
        "image_url": "https://www.gstatic.com/webp/gallery/1.jpg",
        "domain": "tr",
    },
    timeout=180,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
