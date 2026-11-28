cask "ask-desktop" do
  version "1.12.1"
  sha256 "6460b637737c2f699e58af71fed881f61ac2f39e448093c17fc78f6c957f331a"

  url "https://github.com/yeasy/ask/releases/download/v#{version}/ask-desktop-macos-universal.zip"
  name "ASK Desktop"
  desc "Agent Skills Kit - The Package Manager for Agent Skills (Desktop App)"
  homepage "https://github.com/yeasy/ask"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "ask-desktop.app"

  zap trash: [
    "~/.ask",
  ]
end
