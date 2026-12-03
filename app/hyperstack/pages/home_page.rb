module Pages
  class HomePage < HyperComponent
    render do
      header_class = 'flex flex-col gap-4 border-b border-slate-800 pb-6 ' \
                     'sm:flex-row sm:items-center sm:justify-between'

      DIV(class: 'min-h-screen bg-slate-950 text-slate-100') do
        DIV(class: 'mx-auto flex max-w-4xl flex-col gap-6 px-4 py-12 sm:px-6') do
          HEADER(class: header_class) do
            DIV(class: 'flex flex-col gap-2') do
              DIV(class: 'flex items-center gap-2') do
                ::Components::Ui::Badge(label: 'Hyperstack SPA', tone: :brand)
                ::Components::Ui::Badge(label: 'Opal + Vite + Tailwind v4', tone: :success)
              end
              H1(class: 'text-3xl font-bold tracking-tight text-white') do
                'Hyperstack Client Template'
              end
              P(class: 'text-sm text-slate-400') do
                'Kiến trúc Thin Pages + Feature-Based Hybrid bằng Ruby HyperComponent biên dịch qua Opal.'
              end
            end

            DIV(class: 'rounded-xl border border-slate-800 bg-slate-900/80 px-4 py-3 text-xs text-slate-300') do
              DIV { "APP URL: #{HyperstackApp::Config::Env.app_url}" }
              DIV(class: 'mt-1 text-slate-400') { "API BASE: #{HyperstackApp::Config::Env.api_base_url}" }
            end
          end

          MAIN do
            Features::Example::Components::ExampleWidget(
              heading: 'Quản lý hạng mục HyperComponent'
            )
          end
        end
      end
    end
  end
end
