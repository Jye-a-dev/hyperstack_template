module Features
  module Example
    module Services
      module ExampleService
        class << self
          def bootstrap!
            return unless Stores::ExampleStore.items.empty?

            Stores::ExampleStore.seed_items(Features::Example::Api::ExampleApi.default_items)
          end

          def create_item(title:, category:)
            validation = Features::Example::Schemas::ExampleValidator.validate_input(
              title: title,
              category: category
            )
            return validation unless validation[:valid]

            created = Stores::ExampleStore.add_item(
              title: validation[:data][:title],
              category: validation[:data][:category]
            )
            # @type var empty_errors: Array[String]
            empty_errors = []
            { valid: true, errors: empty_errors, item: created }
          end
        end
      end
    end
  end
end
