cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.19"
  sha256 arm:   "e729fe484623f299cc31e8a9ac27b1b2f96bf4e0bfa306ddc59b95f9dc73c1fa",
         intel: "37fc8cdf34c7f61a356f29aaf8bbf47ebc66e3686bc16f6095eec4e37ed34904"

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
