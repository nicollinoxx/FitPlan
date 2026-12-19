require "test_helper"

class HealthyMetricTest < ActiveSupport::TestCase
  setup { @metric = healthy_metrics(:one) }

  test "recommendation profile describes the person without anything that identifies them" do
    assert_equal({ gender: "male", age: 20, weight_kg: 70.0, height_m: 1.75, bmi: 22.86, bmr_kcal: 1698.75 }, @metric.recommendation_profile)
  end

  test "recommendation profile leaves out what is unknown" do
    assert_equal({ weight_kg: 70.0, height_m: 1.75, bmi: 22.86 }, healthy_metrics(:incomplete).recommendation_profile)
    assert_empty healthy_metrics(:blank).recommendation_profile
  end

  test "calculates the BMI from height and weight alone, and the BMR only with age and gender too" do
    metric = healthy_metrics(:blank)
    metric.update!(weight: 70, height: 1.75)

    assert_equal 22.86, metric.imc.to_f
    assert_nil metric.tmb

    metric.update!(birth_date: 20.years.ago.to_date - 1.day, gender: "male")
    assert_equal 1698.75, metric.tmb.to_f
  end

  test "clears the calculated values when a metric is removed" do
    @metric.update!(height: nil)

    assert_nil @metric.imc
    assert_nil @metric.tmb
  end

  test "classifies the BMI with the WHO adult ranges, each one up to its upper limit" do
    expectations = { underweight: :underweight, normal_floor: :normal, one: :normal, overweight_floor: :overweight,
                     obesity_1: :obesity_1, obesity_2: :obesity_2, obesity_3: :obesity_3 }

    expectations.each do |fixture, expected|
      assert_equal expected, healthy_metrics(fixture).imc_class, fixture
    end
  end

  test "has no BMI class without a BMI" do
    assert_nil healthy_metrics(:blank).imc_class
  end

  test "lists every BMI range in order, the last one open ended" do
    ranges = @metric.imc_ranges

    assert_equal HealthyMetric::CLASSES.keys, ranges.map(&:first)
    assert_equal [ nil, 18.5 ], ranges.first.drop(1)
    assert_equal [ 40, nil ], ranges.last.drop(1)
  end

  test "the adult BMI table does not apply under 18" do
    assert @metric.imc_for_adults?
    assert healthy_metrics(:blank).imc_for_adults?
    assert_not healthy_metrics(:minor).imc_for_adults?
  end

  test "places the BMI on a 15 to 45 scale, clamped at both ends" do
    assert_equal 0, healthy_metrics(:underweight).imc_scale_position
    assert_equal 26.2, @metric.imc_scale_position
    assert_equal 100, healthy_metrics(:obesity_3).imc_scale_position
  end

  test "knows an activity factor for every activity level the recommendations ask about" do
    assert_equal OpenRouter::Recommendation::Restrictions::ACTIVITY_LEVELS.sort, HealthyMetric::ACTIVITY_FACTORS.keys.sort
  end

  test "multiplies the BMR by the activity factor for the daily energy expenditure" do
    assert_equal 2039, @metric.daily_energy("sedentary")
    assert_equal 2930, @metric.daily_energy("very_active")
  end

  test "suggests calories for each goal from the daily energy expenditure" do
    assert_equal({ lose_weight: 2430, maintain_weight: 2930, gain_muscle: 3230 }, @metric.calorie_targets("very_active"))
  end

  test "never suggests eating below the BMR to lose weight, and says when it held the deficit back" do
    assert_equal 1699, @metric.calorie_targets("sedentary")[:lose_weight]
    assert @metric.deficit_limited?("sedentary")
    assert_not @metric.deficit_limited?("very_active")
  end

  test "suggests nothing without a BMR" do
    metric = healthy_metrics(:incomplete)

    assert_nil metric.daily_energy("sedentary")
    assert_nil metric.calorie_targets("sedentary")
    assert_not metric.deficit_limited?("sedentary")
  end
end
