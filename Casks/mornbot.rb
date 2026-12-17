cask "mornbot" do
  version "0.2.7"
  sha256 "d541025f0246795e0feb61c3abb6feb5476e955e0b25caf521b97d8ce5a85930"

  url "https://github.com/TsukumiStudio/MornBot/releases/download/v#{version}/MornBot-#{version}-mac-arm64.dmg"
  name "MornBot"
  desc "Chat with Gemini and send tasks to MornDeck"
  homepage "https://github.com/TsukumiStudio/MornBot"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MornBot.app"
end
