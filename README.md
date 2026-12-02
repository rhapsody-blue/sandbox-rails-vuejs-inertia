# sandbox-rails-vuejs-inertia

Task management application built with Ruby on Rails 8.1, Inertia.js, Vue 3 (TypeScript), Vite, Tailwind CSS, and PostgreSQL. It has the same CRUD features and UI as `sandbox-rails-hotwire`, `sandbox-nextjs`, and `sandbox-bun-hono-react-router`.

## Requirements

- Docker Desktop (or another Docker Compose-compatible engine)

Ruby and Node.js are not needed on the host. Gems and `node_modules` live in Docker volumes.

## Getting Started

Start the development server. `bin/setup` installs gems and packages (pnpm), prepares the database, and runs Puma together with the Vite dev server:

```sh
docker compose up
```

The application is available at <http://localhost:3003>. Inside the container Puma listens on 3000; Compose publishes it on host port 3003 so it can run next to the other sandboxes. The Vite dev server is published on port 3036; the browser loads modules and hot updates from it directly.

Open <http://localhost:3003>. You are sent to the login page. Sign in with one of the development users from `db/seeds.rb` (local development only):

| Email address | Password |
| --- | --- |
| `alice@example.com` | `password` |
| `bob@example.com` | `password` |

Load or reload them, together with sample tasks:

```sh
docker compose run --rm app bin/rails db:seed
```

Each user sees only their own tasks. Admins see and manage every task. Grant or revoke the admin role; the change applies on the next request:

```sh
docker compose run --rm app bin/rails "users:grant_admin[alice@example.com]"
```

```sh
docker compose run --rm app bin/rails "users:revoke_admin[alice@example.com]"
```

There is no sign-up page or password reset. Create other users in the console:

```sh
docker compose run --rm app bin/rails runner 'User.create!(email_address: "carol@example.com", password: "password")'
```

Vite restarts itself when `vite.config.ts` changes, but the restarted server does not pick up `config/vite.json` (it moves to port 5173 and the pages stay blank). Restart the container instead:

```sh
docker compose restart app
```

After editing the `Gemfile`, install the gems and restart:

```sh
docker compose run --rm app bundle install
docker compose restart app
```

Add a JavaScript package:

```sh
docker compose run --rm app pnpm add <package>
```

## Dev Container

Open the repository in VS Code and choose **Dev Containers: Reopen in Container**. It attaches to the `app` service (with `postgres`) and starts the development server as `docker compose up` does; the app is at <http://localhost:3003>. Inside the container, run commands directly (for example `bin/rubocop` or `pnpm lint`). Run the full test suite, including system specs, from the host with `docker compose run --rm test`.

## Logs

Development and production write JSON lines to standard output, one line per request plus other log entries (SQL at the `debug` level). Follow them with:

```sh
docker compose logs -f app
```

See the Logging section of `AGENTS.md` for the fields.

## Database

PostgreSQL runs in the `postgres` service. It is published on host port 5435 for GUI clients (user `user`, password `password`).

Create a migration, then apply it:

```sh
docker compose run --rm app bin/rails generate migration AddSomethingToTasks
docker compose run --rm app bin/rails db:migrate
```

If `db:migrate` stops at `AddOwnerToTasks` ("tasks must be empty"), your database still has tasks without an owner from before authentication was added. Recreate the development database; this deletes all data and loads the seeds (the development users and sample tasks):

```sh
docker compose run --rm app bin/rails db:reset
```

Open a database console:

```sh
docker compose run --rm app bin/rails dbconsole
```

## Testing

| Layer | Location | Tooling |
| --- | --- | --- |
| Model | `spec/models/` | RSpec + FactoryBot |
| Request | `spec/requests/` | RSpec request specs + `inertia_rails/rspec` |
| System (E2E) | `spec/system/` | RSpec + Capybara + headless Chromium (`selenium` service) |
| Vue components | `app/frontend/**/*.test.ts` | Vitest + Vue Test Utils (jsdom) |

Run the whole RSpec suite. The `test` service starts PostgreSQL and Selenium, prepares the test database, builds the frontend with Vite, and runs RSpec:

```sh
docker compose run --rm test
```

Arguments are passed to `rspec`, for example to run one file or one example:

```sh
docker compose run --rm test spec/system/delete_task_spec.rb
docker compose run --rm test spec/models/task_spec.rb:20
```

Screenshots of failed system specs are written to `tmp/capybara/`.

Selenium keeps running after the test run. Stop it when you are done:

```sh
docker compose stop selenium
```

Run the Vue component tests:

```sh
docker compose run --rm app pnpm test:run
```

## Code Quality

Ruby: RuboCop (rubocop-rails-omakase), with autocorrect:

```sh
docker compose run --rm app bin/rubocop
docker compose run --rm app bin/rubocop -a
```

Frontend: ESLint, Prettier, and type checking with `vue-tsc`:

```sh
docker compose run --rm app pnpm lint
docker compose run --rm app pnpm format
docker compose run --rm app pnpm type-check
```

A pre-commit hook (lefthook, `lefthook.yml`) runs RuboCop, ESLint, and Prettier with autofix on the staged files and re-stages the fixes. `docker compose up` installs it. To install it without starting the server:

```sh
docker compose run --rm --no-deps app git config core.hooksPath .githooks
```

From the host the hook runs inside the `app` container, so Docker must be running when you commit. Skip it once with `git commit --no-verify`.

Run the security scanners:

```sh
docker compose run --rm app bin/brakeman --no-pager
docker compose run --rm app bin/bundler-audit
docker compose run --rm app pnpm audit
```

Run the whole local CI (`config/ci.rb`: style, types, security scans, Vitest, and RSpec):

```sh
docker compose run --rm --entrypoint bin/ci test
```

## Deployment

`Dockerfile` is the production image that Rails generated, plus a Node.js/pnpm step in its build stage for the Vite build. Deploy it with Kamal (`config/deploy.yml`, `.kamal/secrets`) or build and run it yourself:

```sh
docker build -t sandbox_rails_vuejs_inertia .
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value from config/master.key> sandbox_rails_vuejs_inertia
```

The container entrypoint runs `db:prepare` on boot. Production uses the PostgreSQL databases in `config/database.yml`: `primary`, plus `cache`, `queue`, and `cable` for Solid Cache, Solid Queue, and Solid Cable. `/up` is the health check endpoint.

## Environment Variables

| Variable | Description |
| --- | --- |
| `DB_HOST`, `DB_PORT`, `DB_USERNAME`, `DB_PASSWORD` | PostgreSQL connection for development and test. Docker Compose sets them |
| `SELENIUM_REMOTE_URL` | Remote Chromium for system specs. Set by the `test` service; without it a local Chrome is used |
| `RAILS_MASTER_KEY` | Decrypts `config/credentials.yml.enc` in production |
| `SANDBOX_RAILS_VUEJS_INERTIA_DATABASE_PASSWORD` | Production database password |
| `LOG_LEVEL` | Minimum log level (`debug`, `info`, `warn`, `error`, `fatal`). Defaults to `debug` in development and `info` in production (`RAILS_LOG_LEVEL` is also accepted there). Docker Compose forwards the host value, e.g. `LOG_LEVEL=info docker compose up` |
