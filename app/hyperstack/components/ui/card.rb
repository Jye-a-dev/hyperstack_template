module Components
  module Ui
    class Card < HyperComponent
      param :title, default: ''
      param :subtitle, default: ''
      param :extra_class, default: ''

      render do
        SECTION(
          class: "rounded-2xl border border-slate-800 bg-slate-900/70 p-6 shadow-xl backdrop-blur #{extra_class}".strip
        ) do
          unless title.to_s.empty?
            HEADER(class: 'mb-4 flex flex-col gap-1') do
              H2(class: 'text-lg font-semibold tracking-tight text-white') { title.to_s }
              P(class: 'text-sm text-slate-400') { subtitle.to_s } unless subtitle.to_s.empty?
            end
          end
          children.render
        end
      end
    end
  end
end
