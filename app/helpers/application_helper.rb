module ApplicationHelper
  def empty_state(glyph, text, &actions)
    tag.div class: "fp-surface fp-empty" do
      icon(glyph) + tag.p(text) + (capture(&actions) if actions)
    end
  end

  def page_header(title, back: nil, back_label: nil, document_title: title, css: nil, &actions)
    content_for :title, document_title
    render "shared/page_header", title:, back:, back_label:, css:, actions: (capture(&actions) if actions)
  end

  THEME_COLORS = { "light" => "#f4f6f5", "dark" => "#0f1317" }.freeze

  def chosen_theme
    cookies[:theme].presence_in(THEME_COLORS.keys)
  end

  def social_sign_in_button(provider, label, icon:, code:)
    classes = "btn btn-outline-body w-100 d-flex align-items-center justify-content-center gap-2"
    content = icon_label(icon, label)

    if turbo_native_app?
      link_to content, session_handoff_path(provider, code: code), class: classes, aria: { label: t("sessions.new.#{icon}") }
    else
      button_to content, "/auth/#{provider}", method: :post, data: { turbo: false }, class: classes, aria: { label: t("sessions.new.#{icon}") }
    end
  end

  def score(value)
    return value unless value.is_a?(Numeric)

    number_with_precision(value, precision: 1, strip_insignificant_zeros: true, delimiter: t("number.format.delimiter", default: ","))
  end
end
