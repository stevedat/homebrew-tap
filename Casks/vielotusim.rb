cask "vielotusim" do
  version "2.1.4"
  sha256 "c08551e5070beabe3c074f67ecf1d0fa238478999c668bb3e401eb2b2241cf34"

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
