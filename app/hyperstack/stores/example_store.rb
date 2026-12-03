module Stores
  class ExampleStore
    include Hyperstack::State::Observable

    @items = []
    @active_filter = 'all'
    @next_id = 4

    class << self
      def items
        observe { @items }
      end

      def active_filter
        observe { @active_filter }
      end

      def seed_items(initial_items)
        mutate { @items = initial_items }
      end

      def update_filter(filter_name)
        mutate { @active_filter = filter_name.to_s }
      end

      def add_item(title:, category:)
        mutate do
          item = Features::Example::Types::Item.new(
            id: @next_id,
            title: title,
            category: category,
            completed: false
          )
          @next_id += 1
          @items = [item] + @items
          item
        end
      end

      def toggle_item(item_id)
        mutate do
          @items = @items.map do |item|
            item.id == item_id ? item.toggle_completed : item
          end
        end
      end

      def remove_item(item_id)
        mutate do
          @items = @items.reject { |item| item.id == item_id }
        end
      end

      def filtered_items
        observe do
          return @items if @active_filter == 'all'

          @items.select { |item| item.category == @active_filter }
        end
      end

      def completed_count
        observe { @items.count(&:completed) }
      end
    end
  end
end
