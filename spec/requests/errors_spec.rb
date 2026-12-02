require "rails_helper"

RSpec.describe "Error pages" do
  it "renders the global 404 page for an unknown route" do
    get "/no-such-page"

    expect(response).to have_http_status(:not_found)
    expect_inertia.to render_component("Errors/NotFound")
  end

  it "renders the 500 page with a retry path for an unexpected error" do
    sign_in create(:user)
    allow(Task).to receive(:visible_to).and_raise(ActiveRecord::ConnectionNotEstablished)

    allow(Rails.application).to receive(:env_config)
      .and_wrap_original { |original| original.call.merge("action_dispatch.show_exceptions" => :all) }

    get root_path

    expect(response).to have_http_status(:internal_server_error)
    expect_inertia.to render_component("Errors/Error")
    expect(inertia.props[:retryPath]).to eq("/")
  end

  it "sends a nonce-based Content Security Policy" do
    get new_session_path

    csp = response.headers["Content-Security-Policy"]
    expect(csp).to match(/script-src 'self' 'nonce-[^']+'/)
    expect(csp).to match(/style-src 'self' 'nonce-[^']+'/)
    expect(response.body).to match(/<meta name="csp-nonce" content="[^"]+"/)
  end
end
