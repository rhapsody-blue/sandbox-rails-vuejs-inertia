# Run using bin/ci

CI.run do
  step "Setup", "bin/setup --skip-server"

  step "Style: Ruby", "bin/rubocop"
  step "Style: JavaScript (ESLint)", "pnpm lint"
  step "Style: Formatting (Prettier)", "pnpm format:check"
  step "Types: vue-tsc", "pnpm type-check"

  step "Security: Gem audit", "bin/bundler-audit"
  step "Security: pnpm audit", "pnpm audit"
  step "Security: Brakeman code analysis", "bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error"

  step "Tests: Vitest", "pnpm test:run"
  # System specs render real pages, so build the frontend first.
  step "Tests: Vite build", "RAILS_ENV=test bin/vite build"
  step "Tests: RSpec", "bundle exec rspec"


  # Optional: set a green GitHub commit status to unblock PR merge.
  # Requires the `gh` CLI and `gh extension install basecamp/gh-signoff`.
  # if success?
  #   step "Signoff: All systems go. Ready for merge and deploy.", "gh signoff"
  # else
  #   failure "Signoff: CI failed. Do not merge or deploy.", "Fix the issues and try again."
  # end
end
