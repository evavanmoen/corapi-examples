# corapi examples

Lookup fiscal para developers: NIF/CIF español en el censo AEAT y VAT UE en VIES. Devuelve la razón social oficial cuando el registro la publica.

Este repositorio solo contiene ejemplos. El backend no está aquí.

- Docs: https://www.corapi.dev/docs
- Docs ES: https://www.corapi.dev/es/docs
- OpenAPI: https://api.corapi.dev/openapi.json
- Demo NIF: https://www.corapi.dev/validar-nif
- Alta free (100 resolves/mes): https://www.corapi.dev/#signup
- RapidAPI: https://rapidapi.com/corapi/api/corapi-aeat-nif-cif-vies

Copia local del spec: [`openapi.json`](./openapi.json)

## Por qué AEAT y no solo VIES

El dígito de control detecta erratas. No dice si el NIF existe.

VIES cubre el VAT UE. En España, VIES suele devolver el nombre como `---`. El censo AEAT sí publica la razón social.

Una llamada:

```http
POST https://api.corapi.dev/v1/resolve
X-API-Key: YOUR_KEY
```

España → AEAT. Resto de la UE → VIES.

## Demo sin clave

Solo sociedades públicas de la allowlist (Telefónica, Inditex, SAP):

```bash
curl -X POST https://api.corapi.dev/v1/demo/resolve \
  -H 'Content-Type: application/json' \
  -d '{"country":"ES","tax_id":"A28015865"}'
```

Respuesta esperada: `status: resolved`, `company.legal_name: TELEFONICA S.A.`, `metadata.source: aeat_live`.

## RapidAPI

Suscríbete en RapidAPI y llama al proxy. Rapid aporta `X-RapidAPI-Key`; no hace falta una key de corapi.

```bash
export RAPIDAPI_KEY=…
bash examples/resolve-rapidapi.sh
```

## Resolve con API key

```bash
export CORAPI_KEY=cr_live_…
bash examples/resolve.sh
python3 examples/resolve.py
node examples/resolve.js
```

## Estados

| `status` | HTTP | Significado |
|---|---|---|
| `resolved` | 200 | El registro identificó el ID |
| `not_found` | 200 | El registro contestó y el ID no consta |
| `registry_unavailable` | 503 | AEAT/VIES no contestaron y no hay last-known |

`company.legal_name` es el nombre oficial o `null`. Nunca un eco de `raw_name`.

DNI/NIE: envía `raw_name`; la AEAT cruza persona y nombre. CIF: la AEAT identifica por el número; contrasta tú `legal_name`.

## Licencia

MIT. Los datos de censo pertenecen a AEAT / VIES; corapi solo consulta y estructura la respuesta.
