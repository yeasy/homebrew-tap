cask "ask-desktop" do
  version "1.16.2"
  sha256 "fb8d13b1d8d3ad718fccbe681e208fca99b144d01cb6e76db37c902b38ff53bc"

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
