cask "vielotusim" do
  version "2.0.11"
  sha256 "7e399d90ceaa3accc77d6c8c36cefa08c925e4521d7f39dc5d2f7c513fb4a966"

  url "https://github.com/stevedat/VieLotus-IM/releases/download/v#{version}/VieLotusIM.pkg"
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
