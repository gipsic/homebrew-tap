cask "project-monitor" do
  version "1.6"
  sha256 "b45b4c7dd75890939dc526a01e5caf1eed9effb394f0d296f116e5a5bba1695c"

  url "https://github.com/gipsic/project-monitor/releases/download/v#{version}/ProjectMonitor-#{version}.zip"
  name "Project Monitor"
  desc "Shows CPU, RAM and disk use by project and AI agent in the menu bar"
  homepage "https://github.com/gipsic/project-monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Project Monitor.app"

  uninstall quit: "com.gipsic.project-monitor"

  zap trash: "~/Library/Preferences/com.gipsic.project-monitor.plist"
end
