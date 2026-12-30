<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-report-data-api"><img src="images/banner.png" alt="Market Report Data API by Makerhook" width="100%"></a>
</p>

# Market Report Data API

[![Get API key](https://img.shields.io/badge/Makerhook-Get%20an%20API%20key-111827)](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Makerhook Market Report Data API** reads the figures of the reports you bought as “PDF + sources”: the list of tables and charts, the exact values of each with its unit and source, and the publications cited.

- **List My Reports** — Reports bought by the logged-in customer or shared with them, most recent first: licence, dates, state of access, languages that can be read, formula bought (pdf or pdf_sources) and, for a PDF-only report, the page to complete it (upgrade_url).
- **List Tables and Charts** — Tables and charts of a report bought: title, unit, columns and page.
- **Read a Table or Chart** — Exact figures of one table or chart of a report bought, with its unit and source.
- **List the Sources Cited** — Sources cited by a report bought, with their publisher and the tables that use them.

Use it to feed a dashboard, a spreadsheet or a model with sourced market figures instead of copying them from a PDF.

| Endpoint | Request | Cost |
|---|---|---|
| [List My Reports](#list-my-reports) | `GET /v1/account/reports` | Included with your reports |
| [List Tables and Charts](#list-tables-and-charts) | `GET /v1/account/reports/{report}/tables` | Included with your reports |
| [Read a Table or Chart](#read-a-table-or-chart) | `GET /v1/account/reports/{report}/tables/{table}` | Included with your reports |
| [List the Sources Cited](#list-the-sources-cited) | `GET /v1/account/reports/{report}/sources` | Included with your reports |

## Table of contents

- [How it works](#how-it-works)
- [List My Reports](#list-my-reports)
- [List Tables and Charts](#list-tables-and-charts)
- [Read a Table or Chart](#read-a-table-or-chart)
- [List the Sources Cited](#list-the-sources-cited)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why Makerhook?](#why-makerhook)
- [FAQ](#faq)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a Makerhook account](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api)** and copy your API key from [your account](https://makerhook.com/en/account/mcp?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api).
2. **Call `https://api.makerhook.com`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or give the same data to your AI assistant with the [MCP server](https://makerhook.com/en/api-mcp?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api).

```bash
export MAKERHOOK_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## List My Reports

Reports bought by the logged-in customer or shared with them, most recent first: licence, dates, state of access, languages that can be read, formula bought (pdf or pdf_sources) and, for a PDF-only report, the page to complete it (upgrade_url). Start here to get the report identifiers.

`GET https://api.makerhook.com/v1/account/reports` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `query` | query | string | — | Words to find in the report title. |
| `report_language` | query | string (`en`, `fr`) | — | Only reports bought in this language. |
| `sector` | query | string | — | Sector slug from the catalogue; a sector includes its sub-sectors. |
| `type` | query | string | — | Report type code from the catalogue. |
| `purchased_after` | query | string | — | Only orders placed from this day on (YYYY-MM-DD). |
| `readable_only` | query | boolean | — | Only reports whose text can be read here. |
| `page` | query | integer | — | Page number, from 1. |
| `per_page` | query | integer | — | Results per page. |
| `language` | query | string (`en`, `fr`) | — | Language of titles and page addresses. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports",
    headers=HEADERS,
    params={
        "readable_only": "true",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListMyReports = {
  data?: {
    title?: string;
    report_language?: string;
    licence?: string;
    bought_on?: string;
    publication_month?: string;
    shared?: boolean;
    downloadable?: boolean;
    access_ends_on?: string;
    report_url?: string;
    report?: string;
    readable_in?: string[];
    formula?: string;
    upgrade_url?: string;
  }[];
  pagination?: {
    page?: number;
    per_page?: number;
    total?: number;
    total_pages?: number;
  };
  account_url?: string;
  lang?: string;
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "readable_only": "true",
});

const response = await fetch(`https://api.makerhook.com/v1/account/reports?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListMyReports;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "data": [
    {
      "title": "example",
      "report_language": "example",
      "licence": "example",
      "bought_on": "example",
      "publication_month": "example",
      "shared": false,
      "downloadable": false,
      "access_ends_on": "example",
      "report_url": "example",
      "report": "example",
      "readable_in": [],
      "formula": "example",
      "upgrade_url": "example"
    }
  ],
  "pagination": {
    "page": 0,
    "per_page": 0,
    "total": 0,
    "total_pages": 0
  },
  "account_url": "example",
  "lang": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].title` | string |  |
| `data[].report_language` | string | Language of the report bought. |
| `data[].licence` | string |  |
| `data[].bought_on` | string | Order date (YYYY-MM-DD). |
| `data[].publication_month` | string |  |
| `data[].shared` | boolean | True when a colleague shared the report; false for the customer's own orders. |
| `data[].downloadable` | boolean | The files can be downloaded now from the account page. |
| `data[].access_ends_on` | string | Last day, or past end date, of a limited access; null if unlimited. |
| `data[].report_url` | string |  |
| `data[].report` | string | Identifier to give to the other routes. |
| `data[].readable_in` | string[] | Languages in which the report can be read here; empty when the purchase does not include the source files. |
| `data[].formula` | string | Formula bought: pdf, or pdf_sources (PDF + sources). |
| `data[].upgrade_url` | string | Page where a PDF-only report can be completed with the PDF + sources option; null when there is nothing to propose. |
| `pagination` | object |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total` | integer |  |
| `pagination.total_pages` | integer | 0 when nothing matches. |
| `account_url` | string | Page where the customer downloads the files. |
| `lang` | string |  |

## List Tables and Charts

Tables and charts of a report bought: title, unit, columns and page. Read the figures with `GET /v1/account/reports/{report}/tables/{table}`.

`GET https://api.makerhook.com/v1/account/reports/{report}/tables` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `section` | query | string | — | Only tables of this section. |
| `kind` | query | string (`table`, `chart`) | — | Only tables or only charts. |
| `query` | query | string | — | Words to find in the table titles. |
| `limit` | query | integer | — | Maximum number of items returned. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables",
    headers=HEADERS,
    params={
        "limit": "20",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListTablesAndCharts = {
  report?: string;
  title?: string;
  language?: string;
  data?: {
    id?: string;
    kind?: string;
    number?: number;
    title?: string;
    unit?: string;
    section?: string;
    page?: number;
    columns?: string[];
    row_count?: number;
    citation?: {
      report?: string;
      title?: string;
      language?: string;
      section?: string;
      section_title?: string;
      page?: number;
      table?: string;
      source?: string;
      url?: string;
    };
  }[];
  next_cursor?: string;
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "limit": "20",
});

const response = await fetch(`https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListTablesAndCharts;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "data": [
    {
      "id": "example",
      "kind": "example",
      "number": 0,
      "title": "example",
      "unit": "example",
      "section": "example",
      "page": 0,
      "columns": [],
      "row_count": 0,
      "citation": {}
    }
  ],
  "next_cursor": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `data[]` | object[] |  |
| `data[].id` | string |  |
| `data[].kind` | string |  |
| `data[].number` | integer |  |
| `data[].title` | string |  |
| `data[].unit` | string |  |
| `data[].section` | string |  |
| `data[].page` | integer |  |
| `data[].columns` | string[] |  |
| `data[].row_count` | integer |  |
| `data[].citation` | object |  |
| `next_cursor` | string |  |

## Read a Table or Chart

Exact figures of one table or chart of a report bought, with its unit and source. Columns, rows and years can be filtered to return only what is needed.

`GET https://api.makerhook.com/v1/account/reports/{report}/tables/{table}` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `table` | path | string | ✅ | Table id, printed name (Table 13, Chart 2) or exact title. |
| `format` | query | string (`json`, `csv`, `markdown`) | — | Format of the returned rows. |
| `columns` | query | array | — | Columns to keep, by header name; the table's own order is kept. |
| `rows` | query | string | — | Words searched in the first column; only matching rows are returned. |
| `year_from` | query | integer | — | Keep only content from this year on. |
| `year_to` | query | integer | — | Keep only content up to this year. |
| `limit` | query | integer | — | Rows returned per call. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables/Table%201",
    headers=HEADERS,
    params={
        "format": "json",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ReadATableOrChart = {
  report?: string;
  title?: string;
  language?: string;
  table?: {
    id?: string;
    kind?: string;
    number?: number;
    title?: string;
    unit?: string;
    note?: string;
    source?: string;
    section?: string;
    page?: number;
  };
  row_count?: number;
  next_cursor?: string;
  citation?: {
    report?: string;
    title?: string;
    language?: string;
    section?: string;
    section_title?: string;
    page?: number;
    table?: string;
    source?: string;
    url?: string;
  };
  format?: string;
  columns?: string[];
  rows?: string[][];
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "format": "json",
});

const response = await fetch(`https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables/Table%201?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReadATableOrChart;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "table": {
    "id": "example",
    "kind": "example",
    "number": 0,
    "title": "example",
    "unit": "example",
    "note": "example",
    "source": "example",
    "section": "example",
    "page": 0
  },
  "row_count": 0,
  "next_cursor": "example",
  "citation": {
    "report": "example",
    "title": "example",
    "language": "example",
    "section": "example",
    "section_title": "example",
    "page": 0,
    "table": "example",
    "source": "example",
    "url": "example"
  },
  "format": "example",
  "columns": [
    "example"
  ],
  "rows": [
    [
      "example"
    ]
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `table` | object |  |
| `table.id` | string |  |
| `table.kind` | string |  |
| `table.number` | integer |  |
| `table.title` | string |  |
| `table.unit` | string |  |
| `table.note` | string |  |
| `table.source` | string |  |
| `table.section` | string |  |
| `table.page` | integer |  |
| `row_count` | integer |  |
| `next_cursor` | string |  |
| `citation` | object |  |
| `citation.report` | string |  |
| `citation.title` | string |  |
| `citation.language` | string |  |
| `citation.section` | string |  |
| `citation.section_title` | string |  |
| `citation.page` | integer |  |
| `citation.table` | string |  |
| `citation.source` | string |  |
| `citation.url` | string |  |

## List the Sources Cited

Sources cited by a report bought, with their publisher and the tables that use them.

`GET https://api.makerhook.com/v1/account/reports/{report}/sources` · **Included with your reports** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `report` | path | string | ✅ | Slug of a report from `GET /v1/account/reports`. |
| `language` | query | string (`en`, `fr`) | — | Language of the report to read; by default the language bought, English first when both are. |
| `section` | query | string | — | Only sources of this section's tables. |
| `table` | query | string | — | Only sources of this table. |
| `publisher` | query | string | — | Words to find in the publisher name. |
| `limit` | query | integer | — | Maximum number of items returned. |
| `cursor` | query | string | — | Cursor from the previous answer's next_cursor, to continue reading. |

### Python example

```python
import os

import requests

API_KEY = os.environ["MAKERHOOK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sources",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListTheSourcesCited = {
  report?: string;
  title?: string;
  language?: string;
  data?: {
    id?: string;
    label?: string;
    publisher?: string;
    used_by?: string[];
    citation?: {
      report?: string;
      title?: string;
      language?: string;
      section?: string;
      section_title?: string;
      page?: number;
      table?: string;
      source?: string;
      url?: string;
    };
  }[];
  next_cursor?: string;
};

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sources", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListTheSourcesCited;
console.log(data);
```

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "report": "example",
  "title": "example",
  "language": "example",
  "data": [
    {
      "id": "example",
      "label": "example",
      "publisher": "example",
      "used_by": [],
      "citation": {}
    }
  ],
  "next_cursor": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `report` | string |  |
| `title` | string |  |
| `language` | string |  |
| `data[]` | object[] |  |
| `data[].id` | string |  |
| `data[].label` | string |  |
| `data[].publisher` | string |  |
| `data[].used_by` | string[] |  |
| `data[].citation` | object |  |
| `next_cursor` | string |  |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `MAKERHOOK_API_KEY`.

| Language | `my-reports` | `list-tables` | `read-table` | `list-sources` |
|---|---|---|---|---|
| cURL (Bash) | [my_reports.sh](examples/curl/my_reports.sh) | [list_tables.sh](examples/curl/list_tables.sh) | [read_table.sh](examples/curl/read_table.sh) | [list_sources.sh](examples/curl/list_sources.sh) |
| PHP | [my_reports.php](examples/php/my_reports.php) | [list_tables.php](examples/php/list_tables.php) | [read_table.php](examples/php/read_table.php) | [list_sources.php](examples/php/list_sources.php) |
| C# | [MyReports.cs](examples/csharp/MyReports.cs) | [ListTables.cs](examples/csharp/ListTables.cs) | [ReadTable.cs](examples/csharp/ReadTable.cs) | [ListSources.cs](examples/csharp/ListSources.cs) |
| Go | [my_reports.go](examples/go/my_reports.go) | [list_tables.go](examples/go/list_tables.go) | [read_table.go](examples/go/read_table.go) | [list_sources.go](examples/go/list_sources.go) |
| Java | [MyReportsExample.java](examples/java/MyReportsExample.java) | [ListTablesExample.java](examples/java/ListTablesExample.java) | [ReadTableExample.java](examples/java/ReadTableExample.java) | [ListSourcesExample.java](examples/java/ListSourcesExample.java) |
| Ruby | [my_reports.rb](examples/ruby/my_reports.rb) | [list_tables.rb](examples/ruby/list_tables.rb) | [read_table.rb](examples/ruby/read_table.rb) | [list_sources.rb](examples/ruby/list_sources.rb) |
| Node.js | [my_reports.mjs](examples/nodejs/my_reports.mjs) | [list_tables.mjs](examples/nodejs/list_tables.mjs) | [read_table.mjs](examples/nodejs/read_table.mjs) | [list_sources.mjs](examples/nodejs/list_sources.mjs) |

## Use cases

- **Dashboards** — Load a table of a report as JSON or CSV, without retyping it.
- **Presentations** — Quote a figure with its unit, its page and its source.
- **Fact checking** — List the sources behind a table before using its numbers.

## Why Makerhook?

- **Start without a key** — reports, sectors, report types and companies are public: copy an example and run it.
- **Sourced figures** — reports are based on public sources, cited under every table and chart; Makerhook's own calculations are marked.
- **English and French** — each report exists in both languages, with the same structure and the same figures.
- **Your reports, by API** — the text and tables of the reports bought as “PDF + sources” can be searched and read with your account's key.
- **Same data in your AI assistant** — the hosted MCP server gives Claude, ChatGPT, Cursor and others the same catalogue.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a Makerhook account](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api), copy your API key from [your account](https://makerhook.com/en/account/mcp?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://api.makerhook.com`.

### How much does it cost?

Nothing on top of the reports you bought. The API doesn't use credits. Reports are bought on the site, at the price shown on each report page, excluding VAT. See [Makerhook pricing](https://makerhook.com/en/offers?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api).

### Which reports can be read?

Those bought as “PDF + sources”, or shared with you in that format. A report bought as PDF only is listed, but its text stays closed; you can switch format from your account by paying the difference.

### Can I read only part of a table?

Yes: `columns`, `rows`, `year_from` and `year_to` keep only what you need, and `format` returns JSON, CSV or Markdown.

### How do I name a table?

By its id, its printed name (Table 13, Chart 2) or its exact title. `GET /v1/account/reports/{report}/tables` lists them.

### What may I do with the text and tables?

Use them inside your company, within the licence bought, and quote short excerpts citing Makerhook as the source. Resale, publication, redistribution and model training are not allowed.

### In which languages are the reports?

English and French. The `lang` or `language` parameter chooses the language of the response when the route has one.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.


## Related repositories

- [Market Research API](https://github.com/makerhook/market-research-api)
- [Company Profiles API](https://github.com/makerhook/company-profiles-api)
- [Industry Reports API](https://github.com/makerhook/industry-reports-api)
- [Research Report Search API](https://github.com/makerhook/research-report-search-api)
- [All Makerhook repositories](https://github.com/makerhook)

## Support

- 📚 Read the [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api).
- ✉️ Write to [contact@makerhook.com](mailto:contact@makerhook.com).
- 🔑 [Get your API key](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=market-report-data-api).

---

<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-report-data-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Makerhook" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-report-data-api">Makerhook</a>. Examples are released under the MIT license.</sub>
</p>
