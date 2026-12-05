cask "nidobox" do
  arch arm: "arm64", intel: "85a6c829b519abb12a860d09e51b198b6e69edde09d1210b92aeb98ac7d63a33"

  version "1.5.17"
  sha256 arm:   "fa690708e24407f96c9144075dbdea6cdee23a2b7e05a83b3cf761d100e0c5ab",
         intel: "94e857e79ef4e35245512746c1570bcfc3393db5ec2f763577da16ddf0a03340"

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
