module IconsHelper
  def icon(name, **options)
    tag.i class: class_names("bi", "bi-#{name}", options.delete(:class)), aria: { hidden: true }, **options
  end

  def icon_label(name, text, **options)
    icon(name, **options) + " ".html_safe + text
  end
end
