cask "morndeckapp" do
  version "0.1.6"
  sha256 "9a13133d30283928424f5443160e798020cc94deb62bf7ef7284406e10f8e26a"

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
