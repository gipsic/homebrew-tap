cask "project-monitor" do
  version "1.5"
  sha256 "6f649185ca5e7337a06e76ca16dc436095a54fba8844045dd9d78d8cb6a60e5d"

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
