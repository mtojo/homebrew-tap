cask "ibis-office" do
  version "0.8.14"
  sha256 "ed2bdcf7f39c3b937a08f5fcc88842f0fe0af25d942443a29f61ac45ce614e90"

  url "https://github.com/ibisjp/ibis-office/releases/download/v#{version}/ibisOffice-#{version}-macOS.zip"
  name "ibisOffice"
  desc "Next-gen Office suite"
  homepage "https://github.com/ibisjp/ibis-office"

  depends_on :macos

  app "ibisOffice.app"

  uninstall quit: "jp.ne.ibis.office"

  zap trash: [
    "~/Library/Preferences/jp.ne.ibis.office.plist",
  ]
end
