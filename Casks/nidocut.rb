cask "nidocut" do
  version "0.1.0"
  sha256 "b3ebc1f500001f23f7063e13f336e8991e894dec0db1cb0499713724af24506b"

  url "https://github.com/stevedat/nidocut-releases/releases/download/v#{version}/NidoCut-#{version}.dmg"
  name "NidoCut"
  desc "AI-Native Video & Audio Studio for macOS"
  homepage "https://github.com/stevedat/nidocut-releases"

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
