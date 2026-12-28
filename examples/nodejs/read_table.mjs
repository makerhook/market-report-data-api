// Read a Table or Chart – Node.js example (Node 18+, ES module)
// Usage: MAKERHOOK_API_KEY=your-key node read_table.mjs

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "format": "json",
});
const response = await fetch(`https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/tables/Table%201?${params}`, { headers });
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
