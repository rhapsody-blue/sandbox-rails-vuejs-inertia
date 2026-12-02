# Base class for controllers that render Inertia pages (app/frontend/pages/).
# Share data with all Inertia responses here: https://inertia-rails.dev/guide/shared-data
class InertiaController < ApplicationController
  # The signed-in user for the sidebar, or nil. Reads Current (set by
  # require_authentication) instead of the cookie, so pages that skip
  # authentication, such as ErrorsController's, never query the database.
  inertia_share currentUser: -> {
    user = Current.user
    user && { emailAddress: user.email_address, admin: user.admin? }
  }

  private
    # Validation errors in the shape the Vue forms expect:
    # { "title" => ["Title is required"] } (full messages, one array per attribute).
    def inertia_errors(record)
      record.errors.to_hash(true)
    end
end
