cask "open-scissors" do
  version "2.0.4"
  sha256 "31f5da7198d6779d08c85d64e67cb751e9fd9fae5c1e8274d8c448df2d5fd3b1"

  url "https://github.com/L-at-nnes/OpenScissors/releases/download/v#{version}/OpenScissors-#{version}-macos-arm64.zip"
  name "OpenScissors"
  desc "Offline background remover"
  homepage "https://github.com/L-at-nnes/OpenScissors"

  depends_on :macos

  app "OpenScissors.app"

  uninstall quit: "io.github.l-at-nnes.OpenScissors"

  zap trash: [
    "~/Library/Application Support/OpenScissors",
  ]
end
