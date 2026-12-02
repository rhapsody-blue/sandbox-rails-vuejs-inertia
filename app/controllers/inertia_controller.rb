# Base class for controllers that render Inertia pages (app/frontend/pages/).
# Share data with all Inertia responses here: https://inertia-rails.dev/guide/shared-data
class InertiaController < ApplicationController
  private
    # Validation errors in the shape the Vue forms expect:
    # { "title" => ["Title is required"] } (full messages, one array per attribute).
    def inertia_errors(record)
      record.errors.to_hash(true)
    end
end
