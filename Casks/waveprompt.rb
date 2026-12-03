cask "waveprompt" do
  version "1.3"
  sha256 "c83536cdfaf696b0d245cf075447a48a0385d1bcc762ffcc071a9dc73aabd39f"

  depends_on :macos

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

  app "WavePrompt.app"

  uninstall quit: [
            ]

  zap trash: [
    "~/Library/Preferences/com.discoDSP.WavePrompt.plist",
  ]
end
