# CLAUDE.md

@AGENTS.md

## Claude Code specific notes

- Always run commands via `docker compose run --rm app ...` (never with the host Ruby or Node.js). Run specs with `docker compose run --rm test [rspec args]`.
- After Ruby changes, run `bin/rubocop -a`, `bin/brakeman --no-pager`, and the relevant specs.
- After frontend changes, run `pnpm lint`, `pnpm format`, `pnpm type-check`, and `pnpm test:run` (in the `app` container).
