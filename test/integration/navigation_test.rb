require "test_helper"

class NavigationTest < ActionDispatch::IntegrationTest
  NATIVE_USER_AGENT = "FitPlan iOS (Hotwire Native iOS; Turbo Native iOS)".freeze

  setup { sign_in_as users(:lazaro_nixon) }

  test "the web gets the top bar, the sidebar and the tab bar" do
    get sheets_url

    %w[ fp-topbar fp-sidebar fp-menu fp-tabbar ].each { |navigation| assert_includes response.body, navigation }
  end

  test "the Hotwire Native apps get none of them" do
    get sheets_url, headers: { "User-Agent" => NATIVE_USER_AGENT }

    assert_response :success
    %w[ fp-topbar fp-sidebar fp-menu fp-tabbar ].each { |navigation| assert_not_includes response.body, navigation }
  end
end
