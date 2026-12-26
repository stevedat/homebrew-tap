cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.28"
  sha256 arm:   "cfc35257ab551aa86395d571ecc5383cb98bb2335331a4b6672b0316a4b10720",
         intel: "e794e8eda426e5e3aeb659b8ed0c75fed71e4926b13296f2d05fb6ced1da5d32"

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
