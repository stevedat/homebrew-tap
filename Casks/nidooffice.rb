cask "nidooffice" do
  arch arm: "-arm64", intel: ""

  version "0.13.6"
  sha256 arm:   "a8e6644a370f7eb14139fdae4fb09675608576a4f2bca1dd6afda15777f0a84c",
         intel: "8d8565e9a3462996a50f0444c63d467deffd452e30a24219a0420215bdfe848a"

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
