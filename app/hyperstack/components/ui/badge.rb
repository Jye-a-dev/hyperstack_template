module Components
  module Ui
    class Badge < HyperComponent
      param :label
      param :tone, default: :neutral

      TONE_CLASSES = {
        neutral: 'bg-slate-800 text-slate-200 ring-slate-700',
        brand: 'bg-rose-500/15 text-rose-300 ring-rose-500/30',
        success: 'bg-emerald-500/15 text-emerald-300 ring-emerald-500/30',
        info: 'bg-sky-500/15 text-sky-300 ring-sky-500/30'
      }.freeze

      render do
        tone_class = TONE_CLASSES.fetch(tone.to_sym, TONE_CLASSES[:neutral])
        base_class = 'inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium ring-1 ring-inset'
        SPAN(class: "#{base_class} #{tone_class}") { label.to_s }
      end
    end
  end
end
