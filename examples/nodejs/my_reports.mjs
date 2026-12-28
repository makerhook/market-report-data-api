// List My Reports – Node.js example (Node 18+, ES module)
// Usage: MAKERHOOK_API_KEY=your-key node my_reports.mjs

const headers = { Authorization: `Bearer ${process.env.MAKERHOOK_API_KEY}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "readable_only": "true",
});
const response = await fetch(`https://api.makerhook.com/v1/account/reports?${params}`, { headers });
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
