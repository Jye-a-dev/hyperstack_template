require 'fileutils'

# Ruby 3.2+ removed Object#untaint; hyperstack-config 1.0.alpha1.8 invokes it on paths.
unless Object.method_defined?(:untaint)
  class Object
    def untaint
      self
    end
  end
end

require 'opal'
require 'opal-activesupport'
require 'opal-browser'
require 'hyper-component'

ROOT_DIR = File.expand_path('..', __dir__)
HYPERSTACK_DIR = File.join(ROOT_DIR, 'app', 'hyperstack')
GENERATED_DIR = File.join(ROOT_DIR, 'src', 'generated')

FileUtils.mkdir_p(GENERATED_DIR)

# Copy React 16 + ReactDOM + createReactClass runtime bundled with react-rails/hyper-component
react_variant = ENV['NODE_ENV'] == 'production' ? 'production' : 'development'
react_rails_spec = Gem::Specification.find_by_name('react-rails')
react_source = File.join(
  react_rails_spec.gem_dir,
  'lib',
  'assets',
  'react-source',
  react_variant,
  'react.js'
)
FileUtils.cp(react_source, File.join(GENERATED_DIR, 'react-runtime.js'))

Opal.append_path(HYPERSTACK_DIR)

builder = Opal::Builder.new
builder.build('application')

output_path = File.join(GENERATED_DIR, 'hyperstack.js')
compiled_js = "#{builder}\n"
File.write(output_path, compiled_js, encoding: 'UTF-8')

puts "[opal] Compiled #{output_path} (#{compiled_js.bytesize} bytes, react=#{react_variant})"
