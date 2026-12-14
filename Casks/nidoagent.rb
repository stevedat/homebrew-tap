cask "nidoagent" do
  version "1.5.0"
  sha256 "d5e52b400eabd30399ce0b8248ba66f3274ac8c062c6e79a7ccfb7a99499b4bd"

  url "https://github.com/stevedat/nidoagent-releases/releases/download/v#{version}/NidoAgent-mac-arm64.dmg"
  name "NidoAgent"
  desc "Autonomous AI Coding IDE, Native APM (NidoPulse) & Apple Remote Control"
  homepage "https://github.com/stevedat/nidoagent-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "NidoAgent.app"
  binary "#{appdir}/NidoAgent.app/Contents/Resources/app.asar.unpacked/out/cli/index.js", target: "nidoagent"

  zap trash: [
    "~/Library/Application Support/NidoAgent",
    "~/Library/Caches/com.nidoholdings.nidoagent",
    "~/Library/Caches/com.nidoholdings.nidoagent.ShipIt",
    "~/Library/Preferences/com.nidoholdings.nidoagent.plist",
    "~/Library/Saved Application State/com.nidoholdings.nidoagent.savedState",
  ]
end
