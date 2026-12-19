module RecommendationsHelper
  KIND_STYLES     = { "workout" => %w[ success heart-pulse ], "diet" => %w[ orange egg-fried ], "both" => %w[ body layers ] }.freeze
  MODE_ICONS      = { "add" => "plus-lg", "improve" => "magic" }.freeze
  GOAL_ICONS      = { "lose_weight" => "graph-down-arrow", "gain_muscle" => "graph-up-arrow", "maintain_weight" => "arrow-left-right" }.freeze
  ACTIVITY_ICONS  = { "sedentary" => "house", "lightly_active" => "person-walking", "moderately_active" => "bicycle", "very_active" => "lightning-charge" }.freeze

  def recommendation_mode_label(form, mode, sheet)
    recommendation_choice form, :mode, mode, color: sheet_color(sheet), glyph: MODE_ICONS.fetch(mode), checked: mode == "add",
      title: t("recommendations.form.modes.#{mode}"), hint: t("recommendations.form.hints.#{mode}")
  end

  def recommendation_kind_label(form, kind)
    color, glyph = KIND_STYLES.fetch(kind)

    recommendation_choice form, :kind, kind, color: color, glyph: glyph, checked: kind == "workout",
      title: t("recommendations.form.kinds.#{kind}"), hint: t("recommendations.form.hints.#{kind}")
  end

  def recommendation_chips(form, attribute, options, selected:, icons: {})
    tag.div class: "fp-chips fp-chips-wrap", role: "radiogroup" do
      safe_join(options.map do |value, label|
        glyph = icons[value.to_s]

        form.radio_button(attribute, value, checked: value.to_s == selected.to_s, class: "btn-check") +
          form.label("#{attribute}_#{value}", class: "fp-chip") { safe_join([ (icon(glyph) if glyph), label ].compact) }
      end)
    end
  end

  def recommendation_about
    metrics = Current.user.healthy_metric&.recommendation_profile.present? ? t("recommendations.form.about.metrics") : t("recommendations.form.about.no_metrics")
    language = t("recommendations.form.about.language", language: t("languages.#{I18n.locale}"))

    "#{metrics} #{language}"
  end

  def recommendation_change_labels
    { exercise: t("workouts.form.label.exercise"), series: t("series"), repetitions: t("repetitions"), interval: t("interval"), charge: t("charge"),
      meal: t("diets.form.label.meal"), description: t("diets.form.label.description"), protein_g: t("proteins"), carbohydrate_g: t("carbohydrates"), fat_g: t("fats") }
  end

  private

    def recommendation_choice(form, attribute, value, color:, glyph:, title:, hint:, checked:)
      form.radio_button(attribute, value, checked: checked, class: "btn-check") +
        form.label("#{attribute}_#{value}", class: "fp-choice fp-choice-#{color}") do
          tag.span(icon(glyph), class: "fp-icon-tile") +
            tag.span(tag.strong(title, class: "d-block") + tag.small(hint, class: "text-body-secondary"), class: "min-w-0")
        end
    end
end
