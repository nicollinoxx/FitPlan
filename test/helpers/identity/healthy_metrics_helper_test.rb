require "test_helper"

class Identity::HealthyMetricsHelperTest < ActionView::TestCase
  include ApplicationHelper

  test "labels the open and closed BMI ranges" do
    I18n.with_locale(:pt) do
      assert_equal "abaixo de 18,5", imc_range_label(nil, 18.5)
      assert_equal "18,5 a 25", imc_range_label(18.5, 25)
      assert_equal "40 ou mais", imc_range_label(40, nil)
    end
  end

  test "the BMI ranges fill the whole scale" do
    widths = healthy_metrics(:one).imc_ranges.map { |_, from, to| imc_segment_width(from, to) }

    assert_in_delta 100, widths.sum, 0.05
    assert widths.all?(&:positive?)
  end

  test "a metric with nothing filled in is blank" do
    assert healthy_metric_blank?(nil)
    assert healthy_metric_blank?(healthy_metrics(:blank))
    assert_not healthy_metric_blank?(healthy_metrics(:incomplete))
  end
end
