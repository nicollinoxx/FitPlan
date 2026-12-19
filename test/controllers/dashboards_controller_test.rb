require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:lazaro_nixon)
    sign_in_as(@user)
  end

  test "should get show" do
    get dashboard_url

    assert_response :success
    assert_select "h1", text: I18n.t("dashboards.show.title")
  end

  test "show names every card" do
    get dashboard_url

    assert_response :success
    I18n.t("dashboards.show.cards").except(:days).each_value do |title|
      assert_select "h2", text: title
    end
    assert_select ".translation_missing", false
  end

  test "show explains every card through the shared dialog" do
    get dashboard_url

    assert_response :success
    assert_select "[data-hint-target=?]", "dialog", count: 1
    I18n.t("dashboards.show.hints").each_value do |hint|
      assert_select "[data-hint-body-param=?]", hint
    end
  end

  test "show opens the cards and lets a phone fold them away" do
    get dashboard_url

    assert_response :success
    assert_select "#dashboard_cards.collapse.show"
    assert_select "button[data-bs-target=?][aria-expanded=?]", "#dashboard_cards", "true"
  end

  test "show starts the weekly progress bar empty" do
    sign_in_as users(:finisher)

    get dashboard_url

    assert_response :success
    assert_select ".progress-bar[style=?]", "width: 0"
    assert_select ".progress-bar[data-progress-percentage-value]"
  end

  test "should get charts as turbo_stream" do
    get charts_dashboard_url(format: :turbo_stream)

    assert_response :success
    assert_select "turbo-stream[target=?]", "charts"
  end

  test "charts draw a line of completions and ranked bars" do
    get charts_dashboard_url(format: :turbo_stream)

    assert_response :success
    assert_includes response.body, 'data-chart-type-value="line"'
    assert_includes response.body, 'data-chart-type-value="bar"'
  end

  test "charts name the series in the current locale" do
    get charts_dashboard_url(format: :turbo_stream)

    assert_includes response.body, I18n.t("workout")
  end

  test "charts say so when there is nothing to draw" do
    sign_in_as users(:lazaro)

    get charts_dashboard_url(format: :turbo_stream)

    assert_response :success
    assert_not_includes response.body, 'data-chart-type-value="line"'
    assert_includes response.body, I18n.t("dashboards.charts.empty")
  end
end
