require "test_helper"

class Identity::HealthyMetricsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as(users(:lazaro_nixon))
    @healthy_metric = healthy_metrics(:one)
    @user = users(:lazaro_nixon)
  end

  test "should get new" do
    get new_identity_healthy_metric_url
    assert_response :success
  end

  test "should create healthy_metric" do
    @healthy_metric.destroy

    assert_difference("HealthyMetric.count", 1) do
      post identity_healthy_metric_url, params: { healthy_metric: { height: 180, weight: 75, birth_date: "1990-01-01", gender: "male" } }
    end

    assert_redirected_to identity_healthy_metric_path(HealthyMetric.last)
  end

  test "should create healthy_metric without any metric" do
    @healthy_metric.destroy

    assert_difference("HealthyMetric.count", 1) do
      post identity_healthy_metric_url, params: { healthy_metric: { height: "", weight: "", birth_date: "", gender: "" } }
    end

    assert_nil HealthyMetric.last.gender
    get identity_healthy_metric_url(HealthyMetric.last)
    assert_response :success
  end

  test "should show healthy_metric" do
    get identity_healthy_metric_url(@healthy_metric)
    assert_response :success
  end

  test "should get edit" do
    get edit_identity_healthy_metric_url(@healthy_metric)
    assert_response :success
  end

  test "should update healthy_metric" do
    patch identity_healthy_metric_url(@healthy_metric), params: { healthy_metric: { height: "1.23", weight: "65.2", birth_date: "19/02/1999", gender: "male" } }
    assert_redirected_to identity_healthy_metric_path(@healthy_metric)
  end

  test "should not create healthy_metric with invalid data" do
    @healthy_metric.destroy

    assert_no_difference("HealthyMetric.count") do
      post identity_healthy_metric_url, params: { healthy_metric: { height: -1 } }
    end

    assert_response :unprocessable_entity
  end

  test "show classifies the BMI" do
    get identity_healthy_metric_url
    assert_response :success
    assert_includes response.body, I18n.t("healthy_metric.imc.classes.normal")
  end

  test "show suggests calories per goal" do
    get identity_healthy_metric_url
    assert_includes response.body, I18n.t("healthy_metric.tmb.goals.lose_weight")
  end

  test "show asks for birth date and gender when the BMR cannot be worked out" do
    sign_in_as users(:incomplete_metrics)

    get identity_healthy_metric_url
    assert_includes response.body, I18n.t("healthy_metric.tmb.missing")
  end

  test "show invites to fill the metrics when none is set" do
    sign_in_as users(:blank_metrics)

    get identity_healthy_metric_url
    assert_includes response.body, edit_identity_healthy_metric_path
  end
end
