require "test_helper"

class SessionsHelperTest < ActionView::TestCase
  setup { I18n.locale = :en }
  teardown { I18n.locale = I18n.default_locale }

  test "names the browser and the system" do
    chrome = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36"
    assert_equal({ name: "Chrome on Linux", icon: "laptop" }, session_device(chrome))

    edge = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36 Edg/131.0"
    assert_equal "Edge on Windows", session_device(edge)[:name]

    safari = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1"
    assert_equal({ name: "Safari on iOS", icon: "phone" }, session_device(safari))
  end

  test "the Hotwire Native apps are the FitPlan app" do
    assert_equal({ name: "FitPlan app (iOS)", icon: "phone" }, session_device("FitPlan iOS (Hotwire Native iOS; Turbo Native iOS)"))
    assert_equal "FitPlan app (Android)", session_device("Mozilla/5.0 (Linux; Android 14) Hotwire Native Android")[:name]
  end

  test "falls back when the user agent says nothing useful" do
    assert_equal "Unknown device", session_device(nil)[:name]
    assert_equal "Unknown device", session_device("curl/8.0")[:name]
  end
end
