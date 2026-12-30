cask "dayrun" do
  version "0.1.11"
  sha256 "702636bb9c17c3a33959aa0ad782db9bfd2c26df612c02f695ef9c04f013c909"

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
