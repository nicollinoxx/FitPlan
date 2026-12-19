module HealthyMetric::BodyMassIndex
  extend ActiveSupport::Concern

  included do
    CLASSES = { underweight: 18.5, normal: 25, overweight: 30, obesity_1: 35, obesity_2: 40, obesity_3: Float::INFINITY }.freeze
    SCALE   = 15.0..45.0
  end

  def imc_class
    CLASSES.find { |_, limit| imc < limit }.first if imc
  end

  def imc_ranges
    lower = nil

    CLASSES.map do |name, limit|
      upper = limit.infinite? ? nil : limit
      [ name, lower, upper ].tap { lower = upper }
    end
  end

  def imc_for_adults?
    age.nil? || age >= 18
  end

  def imc_scale_position
    value = imc.to_f.clamp(SCALE.min, SCALE.max)
    ((value - SCALE.min) / (SCALE.max - SCALE.min) * 100).round(1)
  end
end
