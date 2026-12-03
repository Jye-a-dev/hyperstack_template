# backtick_javascript: true

module Features
  module Example
    module Api
      module ExampleApi
        class << self
          def endpoint_url
            "#{HyperstackApp::Config::Env.api_base_url}/examples"
          end

          def default_items
            [
              Features::Example::Types::Item.new(
                id: 1,
                title: 'Khởi tạo HyperComponent DSL với Opal 1.8',
                category: 'core',
                completed: true
              ),
              Features::Example::Types::Item.new(
                id: 2,
                title: 'Kết nối Tailwind CSS v4 @tailwindcss/vite',
                category: 'ui',
                completed: true
              ),
              Features::Example::Types::Item.new(
                id: 3,
                title: 'Kiểm thử reactivity của Hyperstack::State::Observable',
                category: 'state',
                completed: false
              )
            ]
          end
        end
      end
    end
  end
end
