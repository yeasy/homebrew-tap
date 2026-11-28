cask "ask-desktop" do
  version "1.12.2"
  sha256 "d0a40a5b2e9556fd698bc7d87461bd6e025484adf32cbb1caa678cab503da14d"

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
