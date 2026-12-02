cask "pitch-net" do
  version "1.0.1"
  sha256 "b105a600510122b2f460cc23b8b8da091fa9913159f6debf04e0aab1c28702a2"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Natural pitch correction plugin"
  homepage "https://sessionloops.com/pitchnet"

  depends_on :macos

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: "com.SessionLoops.pkg.PitchNet.*"
end
