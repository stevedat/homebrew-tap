cask "nidooffice" do
  arch arm: "-arm64", intel: ""

  version "0.13.5"
  sha256 arm:   "0aad2b5f63c3923e47665462f6b9e8bd010b5ec8cdb6e8a57e4af172222f8823",
         intel: "26f1ba683a6dcb9338459f0d45540241c4e424664832271465f845d06de0badd"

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
