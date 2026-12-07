cask "faro" do
  version "1.4.27"
  sha256 "12838cfd318d977601ec8f8fcc99d737ab815bb0b4a2dc5ed9de0c54792ab58a"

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
