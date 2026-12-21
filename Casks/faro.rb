cask "faro" do
  version "1.4.30"
  sha256 "1f65d2bf95dd198c3f7c3fb9c59df4690ae2b10de6c2265bc6b2ba362f3e0169"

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
