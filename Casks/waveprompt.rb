cask "waveprompt" do
  version "1.2.0"
  sha256 "0abb0cb2b5455b5d15e288257d221feda6010fd914aa57a4754ec551ecfed713"

  url "https://download.discodsp.com/WavePromptMac.#{version}.dmg"
  name "WavePrompt"
  desc "AI music generator"
  homepage "https://www.discodsp.com/waveprompt/"

  livecheck do
    url :homepage
    regex(/<h2>WavePrompt\s*(\d+(?:\.\d+)*)<\/h2>/)
    strategy :page_match do |page, regex|
      page.match(regex)&.[](1)
    end
  end

  depends_on :macos

  app "WavePrompt.app"

  uninstall quit: "com.discoDSP.WavePrompt"

  zap trash: [
    "~/Library/Preferences/com.discoDSP.WavePrompt.plist",
  ]
end
