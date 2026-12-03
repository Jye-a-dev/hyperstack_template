# backtick_javascript: true

module HyperstackApp
  module Config
    module Env
      class << self
        def app_url
          if RUBY_ENGINE == 'opal'
            `window.__APP_ENV__ && window.__APP_ENV__.VITE_APP_URL` || 'http://localhost:5000'
          else
            ENV.fetch('VITE_APP_URL', 'http://localhost:5000')
          end
        end

        def api_base_url
          if RUBY_ENGINE == 'opal'
            `window.__APP_ENV__ && window.__APP_ENV__.VITE_API_BASE_URL` || 'http://localhost:8000/api'
          else
            ENV.fetch('VITE_API_BASE_URL', 'http://localhost:8000/api')
          end
        end
      end
    end
  end
end
