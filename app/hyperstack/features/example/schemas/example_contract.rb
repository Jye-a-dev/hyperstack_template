require 'dry/validation' if RUBY_ENGINE != 'opal'

module Features
  module Example
    module Schemas
      module ExampleValidator
        class << self
          def validate_input(title:, category:)
            # @type var errors: Array[String]
            errors = []
            normalized_title = title.to_s.strip
            normalized_category = category.to_s.strip

            errors << 'Tiêu đề cần ít nhất 3 ký tự.' if normalized_title.length < 3
            unless Features::Example::Types::CATEGORIES.include?(normalized_category)
              errors << "Danh mục phải thuộc: #{Features::Example::Types::CATEGORIES.join(', ')}."
            end

            {
              valid: errors.empty?,
              errors: errors,
              data: { title: normalized_title, category: normalized_category }
            }
          end
        end
      end

      if RUBY_ENGINE != 'opal'
        class ExampleContract < Dry::Validation::Contract
          params do
            required(:title).filled(:string, min_size?: 3, max_size?: 120)
            required(:category).filled(:string, included_in?: Features::Example::Types::CATEGORIES)
          end
        end
      end
    end
  end
end
