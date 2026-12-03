require_relative '../app/hyperstack/features/example/types/example_types'
require_relative '../app/hyperstack/features/example/schemas/example_contract'

contract = Features::Example::Schemas::ExampleContract.new

valid_result = contract.call(title: 'Kiểm thử HyperComponent', category: 'core')
abort("Expected valid contract, got: #{valid_result.errors.to_h}") unless valid_result.success?

invalid_result = contract.call(title: 'ab', category: 'unknown')
abort('Expected invalid contract to fail') if invalid_result.success?

puts '[dry-validation] ExampleContract verified ' \
     "(valid=#{valid_result.success?}, invalid_errors=#{invalid_result.errors.to_h})"
