module Features
  module Example
    module Types
      CATEGORIES = %w[core ui state].freeze

      class Item
        attr_reader :id, :title, :category, :completed

        def initialize(id:, title:, category:, completed: false)
          @id = id
          @title = title
          @category = category
          @completed = completed
        end

        def toggle_completed
          Item.new(id: @id, title: @title, category: @category, completed: !@completed)
        end

        def to_h
          {
            id: @id,
            title: @title,
            category: @category,
            completed: @completed
          }
        end
      end
    end
  end
end
