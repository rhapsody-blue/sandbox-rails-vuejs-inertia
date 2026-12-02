# frozen_string_literal: true

InertiaRails.configure do |config|
  # Asset version: Inertia reloads the page when the Vite build changes.
  config.version = ViteRuby.digest
  # History encryption needs crypto.subtle (a secure context), which the
  # Selenium browser reaching the test server by IP over HTTP does not have.
  # Nothing private is kept in history yet; revisit when authentication lands.
  config.encrypt_history = false
  config.always_include_errors_hash = true
  config.use_script_element_for_initial_page = true
  config.use_data_inertia_head_attribute = true
  config.server_head = true
  config.convert_fragment_redirects = true
end
