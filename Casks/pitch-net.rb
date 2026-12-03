cask "pitch-net" do
  version "1.0.2"
  sha256 "8654e1af99c41a1c09f7690a30639c554a31d90ce1133a864cd754dc7142abd6"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Natural pitch correction plugin"
  homepage "https://sessionloops.com/pitchnet"

  depends_on :macos

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: "com.SessionLoops.pkg.PitchNet.*"
end
