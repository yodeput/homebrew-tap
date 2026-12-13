cask "neonoto" do
  version "1.0.0"
  sha256 "21b09aa17c322b5c65318c3a77bb13fdf46c6d8664dc3c51e0a512928985f09d"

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
