module Identity::HealthyMetricsHelper
  GOAL_ICONS = { lose_weight: "graph-down-arrow", maintain_weight: "arrow-left-right", gain_muscle: "graph-up-arrow" }.freeze

  def imc_range_label(from, to)
    if from.nil?
      t("healthy_metric.imc.below", value: score(to))
    elsif to.nil?
      t("healthy_metric.imc.above", value: score(from))
    else
      t("healthy_metric.imc.between", from: score(from), to: score(to))
    end
  end

  def imc_segment_width(from, to)
    scale = HealthyMetric::SCALE
    lower = (from || scale.min).to_f
    upper = (to || scale.max).to_f

    ((upper - lower) / (scale.max - scale.min) * 100).round(2)
  end

  def healthy_metric_blank?(metric)
    metric.nil? || [ metric.height, metric.weight, metric.birth_date, metric.gender ].all?(&:blank?)
  end
end
