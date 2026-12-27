cask "nidobox" do
  arch arm: "arm64", intel: "x64"

  version "1.5.30"
  sha256 arm:   "f7ee7492270a15096aa7f0dd2fc943659906e82f7857c503f2d555db09aa73cd",
         intel: "8ac432ada75c5c00c02e2404825aa530f9412e15caf0599d41fac71382e7f15e"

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
