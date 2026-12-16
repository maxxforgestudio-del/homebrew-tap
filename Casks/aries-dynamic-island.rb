cask "aries-dynamic-island" do
  version "2.1.1"
  sha256 "5c78eb04a043d52df44e2bf5d84c542a639fe473ea12eb741bdcc8966304fb26"

  url "https://github.com/maxxforgestudio-del/aries-dynamic-island/releases/download/v#{version}/Aries-Dynamic-Island-#{version}.zip"
  name "Aries Dynamic Island"
  desc "Dynamic Island for the notch: music, lyrics, widgets, calls and tools"
  homepage "https://maxxforgestudio-del.github.io/aries-dynamic-island/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Aries Dynamic Island.app"

  zap trash: [
    "~/Library/Application Support/Aries Dynamic Island",
    "~/Library/Preferences/app.aries.dynamicisland.plist",
  ]

  caveats <<~EOS
    Aries isn't from the App Store. The first time, right-click it in
    Applications and choose Open, then Open again.
  EOS
end
