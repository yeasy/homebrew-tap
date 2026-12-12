cask "ask-desktop" do
  version "1.14.0"
  sha256 "a1f6972f2ec4dd863af5652932b9ef2dc0b9f056e709eb273453c8a152572f4c"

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
