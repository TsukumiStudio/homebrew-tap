cask "mornbot" do
  version "0.2.6"
  sha256 "22c1ff9869c1b02285417d613b779807ff331cd055bba704e3f6200b2c539190"

  url "https://github.com/TsukumiStudio/MornBot/releases/download/v#{version}/MornBot-#{version}-mac-arm64.dmg"
  name "MornBot"
  desc "Chat with Gemini and send tasks to MornDeck"
  homepage "https://github.com/TsukumiStudio/MornBot"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MornBot.app"
end
