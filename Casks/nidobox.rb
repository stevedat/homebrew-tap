cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.31"
  sha256 arm:   "5ae0724f85ddaaeb6ce1a34f24eb1fb42a5b3778b16635e6dea725d2f62c1b7c",
         intel: "74f2cbe5d79e21b5197fb347c1fef78fe08a9a6dca6820d81e387468632f51d6"

  url "https://github.com/stevedat/nidobox-releases/releases/download/v#{version}/NidoBox-mac-#{arch}.dmg"
  name "NidoBox"
  desc "LAN file drop, screen share, Capture Studio & OCR, NidoKVM and NTFS suite"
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
