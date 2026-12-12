cask "ibis-office" do
  version "0.8.12"
  sha256 "cc27755cf6417f36166884beb1ea9118b11ee0b5dd3c7b6f3fa485763a9f1d49"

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
