cask "nidobox" do
  arch arm: "arm64", intel: "c8336b9582b16912e96121f202d7e78368f6884c039cb79a7c982e9f619ab666"

  version "1.5.20"
  sha256 arm:   "b348d38f1baeecbf1752a0d6c9bc8fd4d6167bfd615b212f63b3dac16253866c",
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
