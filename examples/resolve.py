#!/usr/bin/env python3
"""Resolve a Spanish CIF against the AEAT census via corapi."""

from __future__ import annotations

import json
import os
import urllib.error
import urllib.request

API = "https://api.corapi.dev/v1/resolve"


def main() -> None:
    key = os.environ.get("CORAPI_KEY")
    if not key:
        raise SystemExit("Set CORAPI_KEY to your corapi API key")

    payload = {
        "country": "ES",
        "tax_id": "A28015865",
        "raw_name": "",
        "raw_address": "gran via 28, madrid",
    }
    req = urllib.request.Request(
        API,
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "Content-Type": "application/json",
            "X-API-Key": key,
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=20) as res:
            print(res.read().decode("utf-8"))
    except urllib.error.HTTPError as exc:
        raise SystemExit(f"{exc.code} {exc.read().decode('utf-8')}") from exc


if __name__ == "__main__":
    main()
