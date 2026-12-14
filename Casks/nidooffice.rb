cask "nidooffice" do
  arch arm: "-arm64", intel: ""

  version "0.13.4"
  sha256 arm:   "a901b27603bc659555e3203f582aa6e5482c9e0495b4bf143b1111ed091e70c7",
         intel: "6ccb3dbcd3405aa6af79b6d0c5353930b7ba5f71460f5b9345692f6a1ab62d7d"

  url "https://github.com/stevedat/nidooffice-releases/releases/download/v#{version}/NidoOffice-#{version}#{arch}.dmg"
  name "NidoOffice"
  desc "Local-first AI-native office suite for Docs, Sheets, Slides, and PDF"
  homepage "https://github.com/stevedat/nidooffice-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "NidoOffice.app"

  zap trash: [
    "~/.nidooffice",
    "~/Library/Application Support/NidoOffice",
    "~/Library/Caches/com.nidooffice.app",
    "~/Library/Caches/com.nidooffice.app.ShipIt",
    "~/Library/Caches/com.nidoholdings.nidooffice",
    "~/Library/Caches/com.nidoholdings.nidooffice.ShipIt",
    "~/Library/HTTPStorages/com.nidooffice.app",
    "~/Library/HTTPStorages/com.nidoholdings.nidooffice",
    "~/Library/Logs/NidoOffice",
    "~/Library/Preferences/com.nidooffice.app.plist",
    "~/Library/Preferences/com.nidoholdings.nidooffice.plist",
    "~/Library/Saved Application State/com.nidooffice.app.savedState",
    "~/Library/Saved Application State/com.nidoholdings.nidooffice.savedState",
  ]
end
