cask "ask-desktop" do
  version "1.12.3"
  sha256 "e57283ad74c69c8323fade8606ad9b586082e2771e69a6310b35807b01563316"

  url "https://github.com/yeasy/ask/releases/download/v#{version}/ask-desktop-macos-universal.zip"
  name "ASK Desktop"
  desc "Agent Skills Kit - The Package Manager for Agent Skills (Desktop App)"
  homepage "https://github.com/yeasy/ask"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ask-desktop.app"

  # Not Developer ID-signed yet: clear Homebrew's quarantine flag so macOS
  # opens the app instead of reporting that it cannot be verified.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ask-desktop.app"], must_succeed: false
  end

  zap trash: "~/.ask"
end
