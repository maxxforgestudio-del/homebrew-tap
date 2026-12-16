cask "aries-dynamic-island" do
  version "2.1.0"
  sha256 "ea1a040756f219bcef42565f75146087fe71374ba648af685e815e3bbf6b76b2"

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
