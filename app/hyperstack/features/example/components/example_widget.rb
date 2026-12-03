module Features
  module Example
    module Components
      class ExampleWidget < HyperComponent
        param :heading, default: 'Bảng theo dõi kiến trúc Hyperstack'

        before_mount do
          @draft_title = ''
          @draft_category = 'core'
          @error_message = ''
          Features::Example::Services::ExampleService.bootstrap!
        end

        def handle_submit(evt)
          evt.prevent_default
          result = Features::Example::Services::ExampleService.create_item(
            title: @draft_title,
            category: @draft_category
          )
          if result[:valid]
            mutate do
              @draft_title = ''
              @error_message = ''
            end
          else
            mutate { @error_message = result[:errors].join(' ') }
          end
        end

        render do
          items = Stores::ExampleStore.filtered_items
          all_items = Stores::ExampleStore.items
          active_filter = Stores::ExampleStore.active_filter
          completed = Stores::ExampleStore.completed_count
          subtitle_text = "Đã hoàn thành #{completed}/#{all_items.length} hạng mục • " \
                          "API: #{Features::Example::Api::ExampleApi.endpoint_url}"
          input_class = 'flex-1 rounded-lg border border-slate-700 bg-slate-950 px-3.5 py-2 text-sm ' \
                        'text-white placeholder-slate-500 focus:border-rose-500 focus:outline-none'
          select_class = 'rounded-lg border border-slate-700 bg-slate-950 px-3 py-2 text-sm ' \
                         'text-slate-200 focus:border-rose-500 focus:outline-none'

          ::Components::Ui::Card(title: heading, subtitle: subtitle_text) do
            FORM(class: 'mb-5 flex flex-col gap-3 sm:flex-row') do
              INPUT(
                type: 'text',
                value: @draft_title,
                placeholder: 'Thêm hạng mục HyperComponent mới...',
                class: input_class
              ).on(:change) do |evt|
                next_val = evt.target.value.to_s
                mutate { @draft_title = next_val }
              end

              SELECT(value: @draft_category, class: select_class) do
                Features::Example::Types::CATEGORIES.each do |cat|
                  OPTION(value: cat, key: cat) { cat.upcase }
                end
              end.on(:change) do |evt|
                next_cat = evt.target.value.to_s
                mutate { @draft_category = next_cat }
              end

              ::Components::Ui::Button(variant: :primary, button_type: 'submit') do
                'Thêm mới'
              end
            end.on(:submit) { |evt| handle_submit(evt) }

            unless @error_message.empty?
              P(class: 'mb-4 rounded-lg border border-rose-500/30 bg-rose-500/10 px-3 py-2 text-xs text-rose-300') do
                @error_message
              end
            end

            DIV(class: 'mb-4 flex flex-wrap gap-2') do
              (%w[all] + Features::Example::Types::CATEGORIES).each do |filter_name|
                is_active = active_filter == filter_name
                ::Components::Ui::Button(
                  key: filter_name,
                  variant: is_active ? :primary : :secondary
                ) do
                  filter_name == 'all' ? 'Tất cả' : filter_name.upcase
                end.on(:click) { Stores::ExampleStore.update_filter(filter_name) }
              end
            end

            UL(class: 'divide-y divide-slate-800/80') do
              items.each do |item|
                LI(
                  key: item.id,
                  class: 'flex items-center justify-between gap-3 py-3'
                ) do
                  DIV(class: 'flex items-center gap-3') do
                    INPUT(
                      type: 'checkbox',
                      checked: item.completed,
                      class: 'h-4 w-4 cursor-pointer accent-rose-500'
                    ).on(:change) { Stores::ExampleStore.toggle_item(item.id) }

                    SPAN(
                      class: item.completed ? 'text-sm text-slate-500 line-through' : 'text-sm text-slate-100'
                    ) { item.title }

                    ::Components::Ui::Badge(label: item.category.upcase, tone: :info)
                  end

                  ::Components::Ui::Button(variant: :ghost) do
                    'Xoá'
                  end.on(:click) { Stores::ExampleStore.remove_item(item.id) }
                end
              end
            end
          end
        end
      end
    end
  end
end
