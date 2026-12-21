# spin-solid

A lightweight Ruby gem that generates a **Solid 2 + Civet** frontend starter supporting `.civet`, `.js`, `.jsx`, `.ts`, and `.tsx` side by side.

The generator uses the shared [spin-frontend](https://github.com/rubyspins/spin-frontend) Ruby gem.

Use it standalone, or combine it with [`spin-road`](https://github.com/rubyspins/spin-road) via `road new NAME --frontend solid`.

## Install

```sh
gem install spin-solid
```

## Use with Road

```sh
gem install spin-road spin-solid
road new bookstore --frontend solid
cd bookstore
```

For starters with `road.frontend.json`, run the following command.

```sh
road spin-up
```

Road prepares the bundle, installs locked
frontend dependencies, runs migrations and starts both servers. Open the URL it prints.
Vite proxies `/items` to Road. Stop both servers with Ctrl-C.

```sh
bundle exec road test
bundle exec road build server.rb -o build/bookstore
```

The test command runs frontend checks before the backend suite. Deploy `build/bookstore`
and its sibling `build/bookstore.assets/` together. The deployed app needs no Node.js or pnpm.

For older Road projects without `road.frontend.json`, run `bundle install`,
`bundle exec ruby server.rb migrate` and `bundle exec road server --port 4593`.
In a second terminal, run `pnpm install --frozen-lockfile && pnpm dev` in `frontend/`.
Use `bin/check` for the backend and `pnpm check` in `frontend/` for the frontend.

## Standalone use (without Road)

```sh
spin-solid new my-ui
cd my-ui
pnpm install --frozen-lockfile
pnpm dev
```

Or from Ruby:

```ruby
require "spin_solid"

SpinSolid.generate("my-ui", path: ".")
```

## Pinned frontend baseline

- `solid-js` 2.0.4, `@solidjs/web` 2.0.4, `@solidjs/vite-plugin` 3.0.1
- `@danielx/civet` 0.11.17 (with pnpm patch updating Civet's Solid JSX prelude to Solid 2 `@solidjs/web` and `JSX.ElementAttributes`)
- `vite` 8.4.0, `typescript` 6.0.3, `vitest` 5.1.2, `happy-dom` 21.0.4
- `@solidjs/testing-library` 1.0.0-rc.2, `@testing-library/jest-dom` 7.0.1
- Node.js `>=22.12.0`, pnpm `>=10.0.0`

## Mixed languages

`civetconfig.json` enables `autoLet`, `coffeeBooleans`, `coffeeComment`, and `solid` across Vite, Vitest, and `pnpm typecheck` (`civet --config ./civetconfig.json --typecheck`). Plain `.js`, `.jsx`, `.ts`, and `.tsx` work in the same project without config changes; replace any `.civet` component (such as `src/components/ItemCard.civet`) with `.tsx` directly.

## Verification

```sh
bin/check
```

With `SPINEL_ROOT` set to a built Spinel checkout, `bin/check` also verifies native compilation of `require "spin_solid"`.

`rdoc --server` previews the API reference at http://localhost:4000 (RDoc 8.1 or later). The released one is at https://rubyspins.org/api/spin-solid/.
