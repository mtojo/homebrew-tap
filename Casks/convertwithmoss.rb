cask "convertwithmoss" do
  arch intel: "-intel"

  version "22.1.0"
  sha256 arm:   "d8dfe7c9812a60e4b08d0984fd9a495e513e383f3079095478a457aaa2161789",
         intel: "031322beec6a87df7e51dd6c6fadbdb81d40681493b53393b8bac3407ad9b6bf"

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
