cask "vielotusim" do
  version "2.1.9"
  sha256 "905bcf120a40c351ad26b95b918c3a3d3b6e80efa4efe84fc07cc1e411a29c90"

  url "https://github.com/stevedat/VieLotus-IM/releases/download/v#{version}/VieLotusIM.pkg"
  name "SenBoard"
  name "VieLotusIM"
  name "Sen Việt"
  desc "Native Vietnamese input method"
  homepage "https://github.com/stevedat/VieLotus-IM"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  pkg "VieLotusIM.pkg"

  uninstall quit:    "org.vielotus.inputmethod.VieLotusIM",
            pkgutil: "org.vielotus.inputmethod.VieLotusIM.pkg"

  zap trash: [
    "~/Library/Application Support/VieLotusIM",
    "~/Library/Caches/org.vielotus.inputmethod.VieLotusIM",
    "~/Library/HTTPStorages/org.vielotus.inputmethod.VieLotusIM",
    "~/Library/Preferences/org.vielotus.inputmethod.VieLotusIM.plist",
  ]
end
