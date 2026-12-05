cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.15"
  sha256 arm:   "f77c5dd5fddd4a26f51c15ce1ce500b8adea578002b5636d780e307645cdff84",
         intel: "cc4535fd8464faa10074874106849e39fda1c45aa2ed6e3e5d9e505033167b2f"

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
