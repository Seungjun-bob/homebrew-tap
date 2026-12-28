cask "dayrun" do
  version "0.1.1"
  sha256 "f97a295e48e4cf6dcf348475f7a3a0815961beced3d1abf0dc362827bda2e50d"

  url "https://github.com/Seungjun-bob/dayrun/releases/download/v#{version}/DayRun-#{version}.dmg"
  name "DayRun"
  desc "Shows how long Claude Code and Codex worked today in the menu bar"
  homepage "https://seisalab.com/en/ai/"

  livecheck do
    url "https://seisalab.com/ai/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "DayRun.app"

  uninstall quit: "com.seisalab.dayrun"

  zap trash: [
    "~/Library/Application Support/com.seisalab.dayrun",
    "~/Library/Caches/com.seisalab.dayrun",
    "~/Library/HTTPStorages/com.seisalab.dayrun",
    "~/Library/Preferences/com.seisalab.dayrun.plist",
  ]
end
