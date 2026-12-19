module SessionsHelper
  BROWSERS = { "Edg" => "Edge", "OPR" => "Opera", "Firefox" => "Firefox", "Chrome" => "Chrome", "Safari" => "Safari" }.freeze
  SYSTEMS  = { "iPhone" => "iOS", "iPad" => "iPadOS", "Android" => "Android", "Mac OS X" => "macOS", "Windows" => "Windows", "Linux" => "Linux" }.freeze

  def session_device(user_agent)
    agent  = user_agent.to_s
    system = SYSTEMS.find { |token, _| agent.include?(token) }&.last

    if agent.include?("Hotwire Native") || agent.include?("Turbo Native")
      app = agent.include?("Android") ? "Android" : "iOS"
      { name: t("sessions.index.app", platform: app), icon: "phone" }
    else
      browser = BROWSERS.find { |token, _| agent.include?(token) }&.last
      name    = [ browser, system ].all? ? t("sessions.index.device", browser:, system:) : (browser || system || t("sessions.index.unknown"))
      { name:, icon: system.in?(%w[iOS Android]) ? "phone" : (system == "iPadOS" ? "tablet" : "laptop") }
    end
  end
end
