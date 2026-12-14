cask "neonoto" do
  version "1.1.0"
  sha256 "9dc624b5665eed7a6dc2a0f9e86f712b9c72999fc2ae86dd0ee6a191bc763fa3"

  url "https://github.com/yodeput/NeoNoto/releases/download/v#{version}/NeoNoto-#{version}-universal.dmg"
  name "NeoNoto"
  desc "Plain-text editor"
  homepage "https://github.com/yodeput/NeoNoto/"

  livecheck do
    url "https://github.com/yodeput/NeoNoto/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NeoNoto.app"

  zap trash: [
    "~/Library/Application Support/NeoNoto",
    "~/Library/Preferences/com.neonoto.NeoNoto.plist",
    "~/Library/Saved Application State/com.neonoto.NeoNoto.savedState",
  ]
end
