require "test_helper"

class NavigationHelperTest < ActionView::TestCase
  helper IconsHelper

  test "shares and requests are their own section, not sheets" do
    request.path = "/sheets/shares"
    assert_equal :shares, nav_section

    request.path = "/sheets/requests/1/preview_content"
    assert_equal :shares, nav_section

    request.path = "/sheets/12/workouts"
    assert_equal :sheets, nav_section
  end

  test "the account pages are the settings section, the rest of /identity the account" do
    %w[/identity/settings /identity/email/edit /sessions /password/edit].each do |path|
      request.path = path
      assert_equal :settings, nav_section, path
    end

    %w[/identity/profile /identity/healthy_metric].each do |path|
      request.path = path
      assert_equal :account, nav_section, path
    end
  end

  test "marks the link of the current section" do
    request.path = "/dashboard"

    assert_includes nav_link_to("Dashboard", "/dashboard", section: :dashboard, glyph: "activity"), 'aria-current="page"'
    assert_not_includes nav_link_to("Sheets", "/sheets", section: :sheets, glyph: "clipboard-data"), 'aria-current'
  end
end
