cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.16"
  sha256 arm:   "051d359dd81c75e3af306990a70ecf9f4d141eb226138fafd14cf41f9e95d1ee",
         intel: "94e857e79ef4e35245512746c1570bcfc3393db5ec2f763577da16ddf0a03340"

  url "https://github.com/stevedat/nidobox-releases/releases/download/v#{version}/NidoBox-mac-#{arch}.dmg"
  name "NidoBox"
  desc "Kextless NTFS read/write, NidoDrop LAN & Live View, NidoKVM, Capture Studio & OCR suite"
  homepage "https://github.com/stevedat/nidobox-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "NidoBox.app"

  zap trash: [
    "~/.config/nidobox",
    "~/Library/Application Support/NidoBox",
    "~/Library/Caches/com.nido.box",
    "~/Library/HTTPStorages/com.nido.box",
    "~/Library/Logs/NidoBox",
    "~/Library/Preferences/com.nido.box.plist",
    "~/Library/Saved Application State/com.nido.box.savedState",
  ]
end
