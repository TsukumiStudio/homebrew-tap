cask "morndeckapp" do
  version "0.1.2"
  sha256 "446eec70c2b307f6d74354b585bffb385abf996ae68d6ff3393926644824bcb1"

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
