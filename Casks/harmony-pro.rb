cask "harmony-pro" do
  version "2.0.0"
  sha256 "9892d8e6067660884a70af34211dc93de21165dc9f7d855c240c26a40698363d"

  url "https://downloads.harmonylabaudio.com/Harmony-Pro-#{version}-macOS.pkg"
  name "Harmony Pro"
  desc "Harmony assistant plugin"
  homepage "https://harmonylabaudio.com/"

  livecheck do
    url "https://harmonylabaudio.com/download"
    regex(/Harmony Pro (\d+(?:\.\d+)*)/)
  end

  depends_on :macos

  pkg "Harmony-Pro-#{version}-macOS.pkg"

  uninstall pkgutil: "com.harmonypro.midiassistant.pkg"
end
