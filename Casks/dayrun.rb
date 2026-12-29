cask "dayrun" do
  version "0.1.5"
  sha256 "7602c2147bb24747f4453e6d6c5c4b2750a953f6d974b1e2337cfa2e77965280"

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
