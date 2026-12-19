module ChartsHelper
  LineChart = Data.define(:labels, :series)

  def line_chart_for(series)
    keys = series.flat_map { |serie| serie[:data].keys }.uniq.sort
    rows = series.map { |serie| { name: serie[:name], values: keys.map { |key| serie[:data].fetch(key, 0) } } }

    LineChart.new(labels: keys, series: rows)
  end

  def bar_chart_for(data, accent:)
    rows = data.to_a.sort_by { |_, value| -value.to_f }

    { labels: rows.map(&:first), series: [ { name: "", values: rows.map(&:last), accent: } ] }
  end

  def chart_period_label(date, period)
    format = { "day" => :chart_day, "week" => :chart_day, "year" => :chart_year }.fetch(period.to_s, :chart_month)
    l(date.to_date, format: format)
  end
end
