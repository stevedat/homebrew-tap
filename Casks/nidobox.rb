cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.13"
  sha256 arm:   "62bf3b350694e588ff9ec753c52370c360ad330e88bf48cade34fd047dbeaa0f",
         intel: "239bec4908b624704b51b85a775c58ae83c12918f80cf6690e247afa6e38dc18"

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
