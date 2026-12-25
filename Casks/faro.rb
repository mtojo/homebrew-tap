cask "faro" do
  version "1.4.34"
  sha256 "caa892da5734cea5f63b38805b52e59f36729eaaf9c48d9cb0fe2d88a0c99cf6"

  url "https://github.com/jhd3197/Faro/releases/download/v#{version}/Faro_#{version}_universal.dmg"
  name "Faro"
  desc "A modern desktop client for SFTP, FTP, SSH, S3-compatible storage, WebDAV, and cloud storage"
  homepage "https://github.com/jhd3197/Faro"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Faro.app"

  uninstall quit: "com.juandenis.faro"

  zap trash: [
    "~/Library/Application Support/com.juandenis.faro",
    "~/Library/Application Support/faro-agentd",
    "~/Library/Caches/com.juandenis.faro",
    "~/Library/Preferences/com.juandenis.faro.plist",
    "~/Library/WebKit/com.juandenis.faro",
  ]
end
