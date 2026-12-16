# Inventory starter (Solid 2 + Civet)

A Road API service on SQLite (`GET /items/:id`, `POST /items`) paired with a Solid 2 + Civet
frontend in `frontend/` that also supports plain `.js`, `.jsx`, `.ts` and `.tsx` files side by
side.

## Requirements

- Ruby 3.3+ and Bundler (for the Road API)
- Node.js >= 22.12 and pnpm >= 10 (for `frontend/`)

## Run in development

In one terminal, start the Road backend:

```sh
bundle install
bundle exec ruby server.rb migrate
bundle exec road server --port 4593
```

In a second terminal, start the Solid frontend (proxying `/items` to `http://127.0.0.1:4593`):

```sh
cd frontend
pnpm install --frozen-lockfile
pnpm dev
```

Open `http://127.0.0.1:5173`. Set `BACKEND_URL` if Road runs on another loopback port.

## Checks and builds

Backend checks (CRuby, plus native with `SPINEL_ROOT`):

```sh
bin/check
```

Frontend checks:

```sh
cd frontend
pnpm typecheck
pnpm test
pnpm build
```

## Mixed languages

`frontend/` uses Civet by default (`autoLet`, `coffeeBooleans`, `coffeeComment`, `solid` in
`frontend/civetconfig.json`), while `.js`, `.jsx`, `.ts` and `.tsx` work in the same project
with no extra config. Replace any `.civet` component (such as `src/components/ItemCard.civet`)
with a `.tsx` file directly if you prefer TypeScript JSX.

## API

| Request | Response |
|---|---|
| `POST /items {"name":"Pen","quantity":3}` | `201 {"id":1,"name":"Pen","quantity":3}` |
| `POST /items` with a blank name or a negative or non-integer quantity | `422 {"error":"invalid","fields":{...}}` |
| `GET /items/1` | `200 {"id":1,"name":"Pen","quantity":3}` |
| `GET /items/99`, any other path | `404 {"error":"not_found"}` |

`quantity` defaults to 0.
