cask "pitch-net" do
  version "1.1.0"
  sha256 "06948e7641df8e1b32b49457e023d39308e78bca08a115f854520390530effcb"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Natural pitch correction plugin"
  homepage "https://sessionloops.com/pitchnet"

  depends_on :macos

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: "com.SessionLoops.pkg.PitchNet.*"
end
