cask "pitch-net" do
  version "1.0.5"
  sha256 "19ff2a9b3cae40a3f3b90fcd4240d282f12cba64b79f78f410bc619565494341"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Natural pitch correction plugin"
  homepage "https://sessionloops.com/pitchnet"

  depends_on :macos

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: "com.SessionLoops.pkg.PitchNet.*"
end
