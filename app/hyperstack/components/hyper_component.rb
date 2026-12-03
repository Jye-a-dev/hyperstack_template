# backtick_javascript: true

if RUBY_ENGINE == 'opal'
  module Hyperstack
    module Internal
      module Component
        module Tags
          class << self
            alias original_included included

            def included(component)
              name, parent = find_name_and_parent(component)
              return unless name && parent

              original_included(component)
            end
          end
        end
      end
    end
  end
end

class HyperComponent
  include Hyperstack::Component

  param_accessor_style :accessors
end

Hyperstack::Component.const_set(:Base, HyperComponent)
