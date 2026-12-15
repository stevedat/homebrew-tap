cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.22"
  sha256 arm:   "a351c5d0daf641e0ec60017bcfaf242db26cc5429e4f91edae2aad4663c12f9b",
         intel: "a3b6c52f6dec10b0e94b0ba359bf94e645b6cc62c70db9af0cc4ae2c20726641"

  url "https://github.com/stevedat/nidobox-releases/releases/download/v#{version}/NidoBox-mac-#{arch}.dmg"
  name "NidoBox"
  desc "Kextless NTFS read/write, NidoDrop LAN & Live View, NidoKVM, Capture Studio & OCR suite"
  homepage "https://tools.nido-holdings.com"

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
