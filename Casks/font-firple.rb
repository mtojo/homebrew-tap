cask "font-firple" do
  version "6.500"
  sha256 "cf54226408455938f477a7c4c35f66b564531ad00bc2021d9e3036deebc6b937"

  url "https://github.com/negset/Firple/releases/download/#{version}/Firple.zip"
  name "Firple"
  desc "A monospaced Japanese font containing ligatures"
  homepage "https://github.com/negset/Firple"

  font "Firple-Bold.ttf"
  font "Firple-BoldItalic.ttf"
  font "Firple-Italic.ttf"
  font "Firple-Regular.ttf"

  zap :not_required
end
