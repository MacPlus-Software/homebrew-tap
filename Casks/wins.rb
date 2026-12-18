cask "wins" do
  version "1.0.0"
  sha256 :no_check

  url "https://macplus-software.com/downloads/Wins%20for%20Mac.zip",
      verified: "macplus-software.com/downloads/"
  name "Wins for Mac"
  desc "Window layouts on the yellow window button and while dragging"
  homepage "https://noteifyapp.com/wins-for-mac/"

  livecheck do
    url "https://macplus-software.com/downloads/Wins%20for%20Mac.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Wins for Mac.app"

  zap trash: [
    "~/Library/Application Support/Wins for Mac",
    "~/Library/Caches/com.macplus-software.Wins-for-Mac",
    "~/Library/HTTPStorages/com.macplus-software.Wins-for-Mac",
    "~/Library/Preferences/com.macplus-software.Wins-for-Mac.plist",
    "~/Library/Saved Application State/com.macplus-software.Wins-for-Mac.savedState",
  ]
end
