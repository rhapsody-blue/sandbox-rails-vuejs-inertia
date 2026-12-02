require "rails_helper"

RSpec.describe "Sessions" do
  let(:user) { create(:user, email_address: "alice@example.com", password: "password") }

  it "renders the login page" do
    get new_session_path

    expect(response).to have_http_status(:ok)
    expect_inertia.to render_component("Sessions/New")
    expect(inertia.props[:currentUser]).to be_nil
  end

  it "redirects signed-out visitors to the login page and back after signing in" do
    get new_task_path
    expect(response).to redirect_to(new_session_path)

    post session_path, params: { email_address: user.email_address, password: "password" }

    expect(response).to redirect_to(new_task_url)
  end

  it "does not return to a non-GET URL after signing in" do
    post tasks_path, params: { task: { title: "Lost" } }
    expect(response).to redirect_to(new_session_path)

    post session_path, params: { email_address: user.email_address, password: "password" }

    expect(response).to redirect_to(root_url)
  end

  it "signs in with the JSON body Inertia sends and shares the current user" do
    expect {
      post session_path, params: { email_address: "ALICE@example.com", password: "password" }, as: :json
    }.to change(user.sessions, :count).by(1)

    expect(response).to redirect_to(root_url)
    get root_path
    expect(inertia.props[:currentUser]).to eq("emailAddress" => "alice@example.com", "admin" => false)
  end

  it "rejects a wrong password with a flash alert" do
    post session_path, params: { email_address: user.email_address, password: "wrong-password" }

    expect(response).to redirect_to(new_session_path)
    follow_redirect!
    expect_inertia.to have_flash(alert: "Try another email address or password.")
  end

  it "redirects signed-in users away from the login page" do
    sign_in user

    get new_session_path

    expect(response).to redirect_to(root_path)
  end

  it "signs out, ends the session, and clears the browser history" do
    sign_in user

    expect { delete session_path }.to change(Session, :count).by(-1)
    expect(response).to redirect_to(new_session_path)
    expect(response).to have_http_status(:see_other)

    follow_redirect!
    expect(response.body).to include(%("clearHistory":true))

    get root_path
    expect(response).to redirect_to(new_session_path)
  end

  it "rate limits login attempts" do
    10.times { post session_path, params: { email_address: user.email_address, password: "wrong-password" } }

    post session_path, params: { email_address: user.email_address, password: "password" }

    follow_redirect!
    expect_inertia.to have_flash(alert: "Too many attempts. Try again later.")
    expect(user.sessions).to be_empty
  end
end
