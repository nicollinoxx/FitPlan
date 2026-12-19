module NavigationHelper
  def web_navigation?
    Current.user.present? && !turbo_native_app?
  end

  def nav_section
    case request.path
    when %r{\A/sheets/(shares|requests)} then :shares
    when %r{\A/sheets}                   then :sheets
    when %r{\A/recommendation}           then :recommendations
    when %r{\A/dashboard}                then :dashboard
    when %r{\A/rankings}                 then :rankings
    when %r{\A/social}                   then :profiles
    when %r{\A/(identity/(settings|email)|sessions|password)} then :settings
    when %r{\A/identity}                 then :account
    end
  end

  def nav_link_to(label, path, section:, glyph:)
    active = nav_section == section

    link_to path, class: [ "nav-link fp-nav-link", ("active" if active) ], aria: { current: ("page" if active) } do
      icon(glyph) + tag.span(label)
    end
  end

  def tab_link_to(label, path, section:, glyph:, fill: true)
    active = nav_section == section

    link_to path, class: [ "fp-tab", ("active" if active) ], aria: { current: ("page" if active) } do
      icon(glyph, class: "bi-idle") +
        icon("#{glyph}#{'-fill' if fill}", class: "bi-active") +
        tag.span(label)
    end
  end
end
