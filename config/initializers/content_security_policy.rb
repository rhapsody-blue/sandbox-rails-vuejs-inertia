# Be sure to restart your server when you modify this file.

# Application-wide Content Security Policy.
# See https://guides.rubyonrails.org/security.html#content-security-policy-header
#
# Vite's scripts and Inertia's injected <style> elements (progress bar, error
# dialog) are allowed by nonce; everything else is served from the app itself.
# The initial page data is a non-executable <script type="application/json">,
# which CSP does not block.
Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src :self
    policy.base_uri    :self
    policy.font_src    :self, :data
    policy.img_src     :self, :data
    policy.object_src  :none
    policy.script_src  :self
    policy.style_src   :self
    policy.connect_src :self
    policy.frame_ancestors :none
    policy.form_action :self

    if Rails.env.development?
      # The Vite dev server serves modules and hot-reloads them over a WebSocket.
      vite = ViteRuby.config.host_with_port
      policy.script_src(*policy.script_src, "http://#{vite}")
      policy.connect_src(*policy.connect_src, "http://#{vite}", "ws://#{vite}")
      # Vite injects CSS as <style> elements without a nonce while developing.
      policy.style_src(*policy.style_src, "http://#{vite}", :unsafe_inline)
      # The Vite client polls for a restarted dev server from a blob: worker.
      policy.worker_src :self, :blob
    end
  end

  # A fresh nonce per request; Inertia reads it from <meta name="csp-nonce">
  # (csp_meta_tag) for the <style> elements it injects.
  config.content_security_policy_nonce_generator = ->(_request) { SecureRandom.base64(16) }
  # 'unsafe-inline' is ignored when a nonce is present, so style-src only gets
  # a nonce outside development (see above).
  config.content_security_policy_nonce_directives = Rails.env.development? ? %w[script-src] : %w[script-src style-src]
  config.content_security_policy_nonce_auto = true
end
