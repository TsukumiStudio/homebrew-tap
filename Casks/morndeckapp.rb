cask "morndeckapp" do
  version "0.1.5"
  sha256 "26de196c502d88b67a7fcacb0bb0d1a7e9105fd13525856350e34b19339a395d"

  url "https://github.com/TsukumiStudio/MornDeck/releases/download/app-v#{version}/MornDeckApp-#{version}-mac.zip"
  name "MornDeckApp"
  desc "Desktop app for MornDeck: each terminal tab as a chat"
  homepage "https://github.com/TsukumiStudio/MornDeck"

  # アプリが自分で更新する
  auto_updates true
  depends_on macos: :ventura

  app "MornDeckApp.app"

  zap trash: [
    "~/Library/Application Support/MornDeckApp",
    "~/Library/Caches/morndeckapp-updater",
    "~/Library/Caches/studio.tsukumi.MornDeckApp",
    "~/Library/Caches/studio.tsukumi.MornDeckApp.ShipIt",
    "~/Library/HTTPStorages/studio.tsukumi.MornDeckApp",
    "~/Library/Preferences/studio.tsukumi.MornDeckApp.plist",
    "~/Library/Saved Application State/studio.tsukumi.MornDeckApp.savedState",
  ]
end
