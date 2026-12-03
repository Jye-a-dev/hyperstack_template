module Components
  module Ui
    class Button < HyperComponent
      param :variant, default: :primary
      param :button_type, default: 'button'
      params { optional :disabled, default: false }
      param :extra_class, default: ''
      fires :click

      VARIANT_CLASSES = {
        primary: 'bg-rose-600 text-white hover:bg-rose-500 focus-visible:outline-rose-500',
        secondary: 'bg-slate-800 text-slate-100 hover:bg-slate-700 ring-1 ring-inset ring-slate-700',
        ghost: 'bg-transparent text-slate-300 hover:bg-slate-800/70 hover:text-white'
      }.freeze

      render do
        variant_class = VARIANT_CLASSES.fetch(variant.to_sym, VARIANT_CLASSES[:primary])
        base_class = 'inline-flex cursor-pointer items-center justify-center gap-2 rounded-lg px-3.5 py-2 text-sm ' \
                     'font-medium transition focus-visible:outline-2 focus-visible:outline-offset-2 ' \
                     'disabled:cursor-not-allowed disabled:opacity-50'
        BUTTON(
          type: button_type,
          disabled: disabled,
          class: "#{base_class} #{variant_class} #{extra_class}".strip
        ) do
          children.render
        end.on(:click) { |evt| click!(evt) }
      end
    end
  end
end
