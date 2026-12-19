module IllustrationsHelper
  def illustration(name)
    tag.div(File.read(Rails.root.join("app/assets/images/illustrations/#{name}.svg")).html_safe, class: "fp-illustration-slot")
  end
end
