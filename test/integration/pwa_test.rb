require "test_helper"

class PwaTest < ActionDispatch::IntegrationTest
  NATIVE_USER_AGENT = "FitPlan iOS (Hotwire Native iOS; Turbo Native iOS)".freeze

  test "the manifest makes the site installable" do
    get pwa_manifest_path(format: :json)

    assert_response :success
    manifest = response.parsed_body
    assert_equal "FitPlan", manifest["name"]
    assert_equal "standalone", manifest["display"]
    assert_includes manifest["icons"].map { |icon| icon["sizes"] }, "512x512"
  end

  test "the service worker is served from the root and knows the offline page" do
    get pwa_service_worker_path(format: :js)

    assert_response :success
    assert_includes response.body, "/offline.html"
  end

  test "the web layout links the manifest, and the Hotwire Native apps do not" do
    get welcome_path
    assert_includes response.body, 'rel="manifest"'

    get welcome_path, headers: { "User-Agent" => NATIVE_USER_AGENT }
    assert_not_includes response.body, 'rel="manifest"'
  end

  test "the theme picked in the app is rendered by the server" do
    cookies[:theme] = "dark"

    get welcome_path
    assert_includes response.body, 'data-bs-theme="dark"'

    get pwa_manifest_path(format: :json)
    assert_equal "#0f1317", response.parsed_body["theme_color"]
  end
end
