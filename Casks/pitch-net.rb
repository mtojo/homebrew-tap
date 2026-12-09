cask "pitch-net" do
  version "1.0.3"
  sha256 "6f31f5de8c06ec41de120a0f8829cc52f850191566f857c575bccc8cb393067b"

  url "https://github.com/SessionLoops/PitchNet/releases/download/v#{version}/PitchNet_Installer.pkg"
  name "PitchNet"
  desc "Natural pitch correction plugin"
  homepage "https://sessionloops.com/pitchnet"

  depends_on :macos

  pkg "PitchNet_Installer.pkg"

  uninstall pkgutil: "com.SessionLoops.pkg.PitchNet.*"
end
