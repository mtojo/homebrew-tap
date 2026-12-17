cask "waveprompt" do
  version "1.4"
  sha256 "86ad44a4a3f2cb3676a159838b2311446fa575d6d4960cbc142a695989cd3e48"

  url "https://download.discodsp.com/WavePromptMac.#{version.major_minor}.dmg"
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
