cask "nidocut" do
  version "0.1.1"
  sha256 "16724b6e34c7a8a937928b19ad4391eb46159319b38309e31ec7cafaea5165fc"

  url "https://github.com/stevedat/nidocut-releases/releases/download/v#{version}/NidoCut-mac-arm64.dmg"
  name "NidoCut"
  desc "Video, Voice & Screen Studio for macOS"
  homepage "https://tools.nido-holdings.com/#nidocut"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "NidoCut.app"
  binary "#{appdir}/NidoCut.app/Contents/MacOS/nidocut"
  binary "#{appdir}/NidoCut.app/Contents/MacOS/nidocut-mcp"

  zap trash: [
    "~/.config/nidocut",
    "~/Library/Application Support/NidoCut",
    "~/Library/Caches/NidoCut",
    "~/Library/Preferences/app.nidocut.plist",
    "~/Library/Saved Application State/app.nidocut.savedState",
  ]
end
