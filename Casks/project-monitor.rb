cask "project-monitor" do
  version "1.4"
  sha256 "ff9a50ba820f3dd3ae999050b3cb8170b68552d73b9c826b49f741d1498a0197"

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
