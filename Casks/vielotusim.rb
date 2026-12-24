cask "vielotusim" do
  version "2.1.6"
  sha256 "531811e0b6acd9ced2181cc9f45546a6254743710d8233c25737c2d7afd90b8a"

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
