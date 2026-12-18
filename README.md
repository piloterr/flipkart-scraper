<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Flipkart Scraper API by Piloterr – scrape Flipkart data as JSON" width="100%"></a>
</p>

# Flipkart Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Flipkart Scraper API** lets you extract public data from Flipkart as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Flipkart Product API** — Read one Flipkart product page, including price, highlights, and reviews.
- **Flipkart Search API** — List Flipkart products from a keyword or a search URL.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Flipkart Product API](#flipkart-product-api) | `/v2/flipkart/product` | 100 | Read one Flipkart product page, including price, highlights, and reviews. |
| [Flipkart Search API](#flipkart-search-api) | `/v2/flipkart/search` | 100 | List Flipkart products from a keyword or a search URL. |

## Table of contents

- [How it works](#how-it-works)
- [Flipkart Product API](#flipkart-product-api)
- [Flipkart Search API](#flipkart-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Flipkart Product API

Read one Flipkart product page, including price, highlights, and reviews.

`GET | POST https://api.piloterr.com/v2/flipkart/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Flipkart product URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/flipkart/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.flipkart.com/apple-iphone-15-black-128-gb/p/itm6ac6485515ae4",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FlipkartProduct = {
  id?: string;
  url?: string;
  name?: string;
  brand?: string;
  color?: string;
  price?: number;
  images?: string[];
  rating?: number;
  reviews?: {
    body?: string;
    date?: string;
    title?: string;
    author?: string;
    rating?: number;
  }[];
  category?: string;
  currency?: string;
  in_stock?: boolean;
  condition?: string;
  highlights?: string[];
  listing_id?: string;
  description?: string;
  rating_count?: number;
  review_count?: number;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.flipkart.com/apple-iphone-15-black-128-gb/p/itm6ac6485515ae4",
});

const response = await fetch(`https://api.piloterr.com/v2/flipkart/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FlipkartProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/flipkart/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.flipkart.com/apple-iphone-15-black-128-gb/p/itm6ac6485515ae4"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "MOBGTAGPTB3VS24W",
  "url": "https://www.flipkart.com/apple-iphone-15-black-128-gb/p/itm6ac6485515ae4",
  "name": "Apple iPhone 15 (Black, 128 GB)",
  "brand": "APPLE",
  "color": "Black",
  "price": 59900,
  "images": [
    "https://rukmini1.flixcart.com/image/1500/1500/xif0q/mobile/h/d/9/-resized-original-imagtc2qzgnnuhxh.jpeg?q=70",
    "https://rukmini1.flixcart.com/image/1500/1500/xif0q/mobile/y/p/n/-original-imagtc5fxzdrdvyc.jpeg?q=70"
  ],
  "rating": 4.6,
  "reviews": [
    {
      "body": "Great for photography nd videography Especially inbuilt 2x zoom helps a lot which is missing in previous basic models",
      "date": "2024-09-05",
      "title": "Mind-blowing purchase",
      "author": "example",
      "rating": 5
    },
    {
      "body": "Nice photo",
      "date": "2024-08-24",
      "title": "Value-for-money",
      "author": "example",
      "rating": 4
    }
  ],
  "category": "mobile",
  "currency": "INR",
  "in_stock": true,
  "condition": "new",
  "highlights": [
    "Store upto 3000 photos",
    "128 GB ROM"
  ],
  "listing_id": "LSTMOBGTAGPTB3VS24W7RH6ZZ",
  "description": "Buy Apple iPhone 15 online at best price with offers in India. Apple iPhone 15 (Black, 128 GB) features and specifications include 128 GB…",
  "rating_count": 250599,
  "review_count": 10733,
  "price_display": "₹59,900"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `brand` | string |  |
| `color` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `rating` | number |  |
| `reviews[]` | object[] |  |
| `reviews[].body` | string |  |
| `reviews[].date` | string |  |
| `reviews[].title` | string |  |
| `reviews[].author` | string |  |
| `reviews[].rating` | integer |  |
| `category` | string |  |
| `currency` | string |  |
| `in_stock` | boolean |  |
| `condition` | string |  |
| `highlights` | string[] |  |
| `listing_id` | string |  |
| `description` | string |  |
| `rating_count` | integer |  |
| `review_count` | integer |  |
| `price_display` | string |  |

## Flipkart Search API

List Flipkart products from a keyword or a search URL.

`GET | POST https://api.piloterr.com/v2/flipkart/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Flipkart search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/flipkart/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "laptop",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FlipkartSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    rating?: number;
    category?: string;
    currency?: string;
    in_stock?: boolean;
    position?: number;
    subtitle?: string;
    warranty?: string;
    highlights?: string[];
    listing_id?: string;
    rating_count?: number;
    review_count?: number;
    price_display?: string;
    original_price?: number;
    discount_percent?: number;
    original_price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "laptop",
});

const response = await fetch(`https://api.piloterr.com/v2/flipkart/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FlipkartSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/flipkart/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "laptop"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "COMHPDSBJKJFC7MN",
      "url": "https://www.flipkart.com/acer-aspire-14-amd-ryzen-3-3200u-8-gb-512-gb-ssd-windows-11-home-as14-39-notebook/p/itm4f3c5d31d72cf?pid=COMHPDS…",
      "name": "Acer Aspire 14 AMD Ryzen 3 3200U - (8 GB/512 GB SSD/Windows 11 Home) AS14-39 Notebook",
      "image": "https://rukmini1.flixcart.com/image/312/312/xif0q/computer/n/d/z/-original-imahr5dshqxdfjmd.jpeg?q=70",
      "price": 39768,
      "rating": 4.1,
      "category": "Laptops",
      "currency": "INR",
      "in_stock": true,
      "position": 1,
      "subtitle": "14 inch, Light Silver, 1.45 kg",
      "warranty": "1 Year Onsite Service",
      "highlights": [
        "AMD Ryzen 3 Processor",
        "8 GB DDR4 RAM"
      ],
      "listing_id": "LSTCOMHPDSBJKJFC7MNIPYCLW",
      "rating_count": 1430,
      "review_count": 131,
      "price_display": "₹39,768",
      "original_price": 88990,
      "discount_percent": 55,
      "original_price_display": "₹88,990"
    }
  ],
  "pagination": {
    "next": "https://www.flipkart.com/search?q=laptop&page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 58,
    "total_results": 1375
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rating` | number |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].position` | integer |  |
| `results[].subtitle` | string |  |
| `results[].warranty` | string |  |
| `results[].highlights` | string[] |  |
| `results[].listing_id` | string |  |
| `results[].rating_count` | integer |  |
| `results[].review_count` | integer |  |
| `results[].price_display` | string |  |
| `results[].original_price` | integer |  |
| `results[].discount_percent` | integer |  |
| `results[].original_price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Flipkart plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Flipkart?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/flipkart/product` **100**, `/v2/flipkart/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Flipkart API return?

Each endpoint returns structured JSON: **Flipkart Product** — `id`, `url`, `name`, `brand`, `color`, `price`; **Flipkart Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Flipkart is a trademark of its respective owner. This repository is not affiliated with or endorsed by Flipkart. Examples are released under the MIT license.</sub>
