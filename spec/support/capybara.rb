require "capybara/rspec"

Capybara.server = :puma, { Silent: true }
Capybara.default_max_wait_time = 5

RSpec.configure do |config|
  config.before(:each, type: :system) do
    if (remote_url = ENV["SELENIUM_REMOTE_URL"].presence)
      Capybara.server_host = "0.0.0.0"
      Capybara.server_port = 3100
      Capybara.app_host = "http://#{Socket.ip_address_list.find(&:ipv4_private?).ip_address}:#{Capybara.server_port}"
      driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1000 ],
                           options: { browser: :remote, url: remote_url } do |driver_options|
        # Inertia's history encryption needs crypto.subtle, which Chrome only
        # offers in a secure context. Plain HTTP to the container's IP is not
        # one, so mark this origin as secure for the test browser.
        driver_options.add_argument("--unsafely-treat-insecure-origin-as-secure=#{Capybara.app_host}")
      end
    else
      driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1000 ]
    end
  end
end

Capybara.enable_aria_label = true
