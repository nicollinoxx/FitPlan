module HealthyMetric::EnergyExpenditure
  extend ActiveSupport::Concern

  included do
    ACTIVITY_FACTORS = {
      "sedentary"         => 1.2,
      "lightly_active"    => 1.375,
      "moderately_active" => 1.55,
      "very_active"       => 1.725
    }.freeze

    DEFICIT = 500
    SURPLUS = 300
  end

  def daily_energy(activity_level)
    (tmb.to_f * ACTIVITY_FACTORS.fetch(activity_level)).round if tmb
  end

  def calorie_targets(activity_level)
    return unless tmb

    maintain = daily_energy(activity_level)
    { lose_weight: [ maintain - DEFICIT, tmb.to_f.round ].max, maintain_weight: maintain, gain_muscle: maintain + SURPLUS }
  end

  def deficit_limited?(activity_level)
    tmb.present? && daily_energy(activity_level) - DEFICIT < tmb.to_f.round
  end
end
