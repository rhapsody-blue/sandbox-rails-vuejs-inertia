# frozen_string_literal: true

InertiaRails.configure do |config|
  # Asset version: Inertia reloads the page when the Vite build changes.
  config.version = ViteRuby.digest
  # Encrypt the page props Inertia keeps in browser history, and clear them on
  # logout (SessionsController#destroy), so Back cannot show another user's
  # tasks. Needs a secure context (HTTPS or localhost); see spec/support/capybara.rb.
  config.encrypt_history = true
  config.always_include_errors_hash = true
  config.use_script_element_for_initial_page = true
  config.use_data_inertia_head_attribute = true
  config.server_head = true
  config.convert_fragment_redirects = true
end
