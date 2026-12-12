cask "faro" do
  version "1.4.28"
  sha256 "ef215346b4f10491afa49d35288035ba6926416e1c34dc099d4084f66495dddf"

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
