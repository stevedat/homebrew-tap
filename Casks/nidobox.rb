cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.14"
  sha256 arm:   "1f8965ef2e8e3b3c2f563fd6a37c289f3d3f65439080d59187bf7dd57e8846e6",
         intel: "91ddfb55095f6fa06dd33dfbc8795e15b9f508a7ff212753694eb27307549101"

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
