cask "ask-desktop" do
  version "1.13.0"
  sha256 "98e035ccc66354df26f689d6ec2e6055486a216666cc51f275e6f50066463225"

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
