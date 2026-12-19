require "test_helper"

class ChartsHelperTest < ActionView::TestCase
  test "series are laid on the union of their dates, with zero for a gap" do
    chart = line_chart_for([
      { name: "Workout", data: { Date.new(2026, 1, 1) => 2, Date.new(2026, 2, 1) => 1 } },
      { name: "Diet",    data: { Date.new(2026, 2, 1) => 3 } }
    ])

    assert_equal [ Date.new(2026, 1, 1), Date.new(2026, 2, 1) ], chart.labels
    assert_equal [ [ 2, 1 ], [ 0, 3 ] ], chart.series.map { |serie| serie[:values] }
  end

  test "bars are sorted from the largest value" do
    chart = bar_chart_for({ "A" => 1, "B" => 5 }, accent: "success")

    assert_equal [ "B", "A" ], chart[:labels]
    assert_equal [ 5, 1 ], chart[:series].first[:values]
  end
end
