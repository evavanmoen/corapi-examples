#!/usr/bin/env node
// Resolve a Spanish CIF against the AEAT census via corapi.

const key = process.env.CORAPI_KEY;
if (!key) {
  console.error("Set CORAPI_KEY to your corapi API key");
  process.exit(1);
}

const res = await fetch("https://api.corapi.dev/v1/resolve", {
  method: "POST",
  headers: {
    "Content-Type": "application/json",
    "X-API-Key": key,
  },
  body: JSON.stringify({
    country: "ES",
    tax_id: "A28015865",
    raw_name: "",
    raw_address: "gran via 28, madrid",
  }),
});

const body = await res.json();
if (!res.ok) {
  console.error(res.status, body);
  process.exit(1);
}
console.log(JSON.stringify(body, null, 2));
