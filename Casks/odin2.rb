cask "odin2" do
  version "2.4.2"
  sha256 "b535ec02ca12cbbffc094c1dade69149d3ac711b3da77a5a874b77699370b6f5"

  url "https://github.com/TheWaveWarden/odin2/releases/download/v#{version}/Odin#{version}MacInstaller.pkg"
  name "Odin 2"
  desc "24-voice polyphonic hybrid synthesizer"
  homepage "https://github.com/TheWaveWarden/odin2"

  depends_on :macos

  pkg "Odin#{version.csv.first}MacInstaller.pkg",
      choices: [
        {
          "choiceIdentifier" => "installer_choice_1",
          "choiceAttribute"  => "selected",
          "attributeSetting" => 1,
        },
        {
          "choiceIdentifier" => "installer_choice_2",
          "choiceAttribute"  => "selected",
          "attributeSetting" => 1,
        },
        {
          "choiceIdentifier" => "installer_choice_3",
          "choiceAttribute"  => "selected",
          "attributeSetting" => 1,
        },
      ]

  uninstall pkgutil: [
    "com.thewavewarden.pkg.odin2AU",
    "com.thewavewarden.pkg.odin2CLAP",
    "com.thewavewarden.pkg.odin2VST",
  ]
end
