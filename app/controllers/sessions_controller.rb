class SessionsController < InertiaController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_path, alert: "Too many attempts. Try again later." }

  def new
    return redirect_to root_path if authenticated?

    render inertia: "Sessions/New"
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
      redirect_to after_authentication_url
    else
      redirect_to new_session_path, alert: "Try another email address or password."
    end
  end

  # clear_history makes the browser drop the history entries Inertia stored
  # (page props of the signed-in user), so Back cannot show them after logout.
  def destroy
    terminate_session
    redirect_to new_session_path, status: :see_other, inertia: { clear_history: true }
  end
end
