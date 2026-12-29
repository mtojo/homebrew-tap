cask "convertwithmoss" do
  arch intel: "-intel"

  version "22.2.0"
  sha256 arm:   "f7abf9a91a5c4a5b607ce084d114295eef07659217806213c06eab94252ab5ff",
         intel: "124d1b2f788ad27f0a9f7f1906080fa6fc19c5fb0579c846d81ec3d0aab21fbb"

  url "https://www.mossgrabers.de/Software/ConvertWithMoss/ConvertWithMoss-Installers-macos-15#{arch}/ConvertWithMoss-#{version}.dmg"
  name "ConvertWithMoss"
  desc "Multisample format converter"
  homepage "https://www.mossgrabers.de/Software/ConvertWithMoss/ConvertWithMoss.html"

  livecheck do
    url "https://github.com/git-moss/ConvertWithMoss"
    regex(/^(\d+(?:\.\d+)*)$/)
    strategy :git
  end

  depends_on :macos

  app "ConvertWithMoss.app"

  uninstall quit: [
              "com.oracle.java.de.mossgrabers.convertwithmoss.ui",
              "de.mossgrabers.convertwithmoss.ui",
            ]

  zap trash: [
    "~/Library/Preferences/de.mossgrabers.convertwithmoss.plist",
    "~/Library/Preferences/de.mossgrabers.convertwithmoss.ui.plist",
  ]
end
