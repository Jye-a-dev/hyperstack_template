# backtick_javascript: true

require 'opal'
require 'opal-activesupport'
require 'native'
require 'browser'
require 'browser/delay'
require 'browser/interval'
require 'hyper-state'
require 'hyper-component'

require 'config/env'
require 'components/hyper_component'
require 'components/ui/badge'
require 'components/ui/button'
require 'components/ui/card'
require 'features/example/types/example_types'
require 'features/example/schemas/example_contract'
require 'features/example/api/example_api'
require 'stores/example_store'
require 'features/example/services/example_service'
require 'features/example/components/example_widget'
require 'pages/home_page'

if RUBY_ENGINE == 'opal'
  mount_hyperstack = lambda do
    container = `document.getElementById('app')`
    if container
      element = Hyperstack::Component::ReactAPI.create_element(Pages::HomePage)
      Hyperstack::Component::ReactAPI.render(element, container)
    end
  end

  ready_state = `document.readyState`
  if ready_state == 'loading'
    `document.addEventListener('DOMContentLoaded', function() { #{mount_hyperstack.call} })`
  else
    mount_hyperstack.call
  end
end
