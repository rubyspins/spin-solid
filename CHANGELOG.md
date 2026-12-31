# Changelog

## Unreleased

- Needs Ruby 3.4 or later. Ruby 3.2 has reached the end of its life, and 3.3 does in March 2027.
- `spin.toml` has the gem's version again. It still said 0.1.1 in 0.1.2 and 0.1.3.

## [0.1.4] - 2026-12-31

- The gem's files have no `# frozen_string_literal: true`: run Ruby with `--enable-frozen-string-literal` to freeze string literals, as Spinel does.

## [0.1.3] - 2026-12-28

- The code is formatted with [spin-lint](https://github.com/rubyspins/spin-lint). The gem's behavior does not change.

## [0.1.2] - 2026-12-21

- Use the shared spin-frontend generator while preserving existing templates and the Road adapter.

## [0.1.1] - 2026-12-17

- Show the shared Road development, test and build commands for starters with `road.frontend.json`. Keep separate server instructions for older Road versions.

## [0.1.0] - 2026-12-16

- Initial `spin-solid` gem: offline Solid 2 + Civet starter with mixed `.civet`/`.js`/`.jsx`/`.ts`/`.tsx` support, standalone `spin-solid new` CLI, and `SpinSolid::RoadFrontend` plugin adapter for `road new NAME --frontend solid`.
