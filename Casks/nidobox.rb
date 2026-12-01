cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.11"
  sha256 arm:   "5f7914811e848a826cd7f2ec162f46bd22174a418e3efef2bf4d8dcf0a8d2a64",
         intel: "28bc2138e1088d434be39dcdd22ddc3a77ae9ef65d5116ad83a377e9a071154c"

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
