cask "project-monitor" do
  version "1.8"
  sha256 "0062a24936cbade30f1071db38224a81f8f99a627d1383b195b2145de970b07e"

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
