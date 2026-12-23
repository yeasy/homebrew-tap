cask "mdpress-desktop" do
  version "0.35.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "2eb25afc0ddf7dbea0097f50dae91da9fc33be54776bf25a159bd17371a3dd5d"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "6104768e47b7ac1e318c5c70cf30068e619bd51f2a29217f1e2e60db01fd504c"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "7afd3211b598fc8ff8ea41ffec409d985c6a8ea93f14753cf3dfef53caf1e13b"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-x86_64.zip"
  end

  name "mdPress Desktop"
  desc "Read and publish local Markdown projects in a native Mac app"
  homepage "https://github.com/yeasy/mdPress"

  depends_on macos: :ventura

  app "mdPress.app"
  binary "mdPress.app/Contents/Resources/mdpress-desktop"

  caveats <<~EOS
    Open mdPress from #{appdir}, or run mdpress-desktop.
    If macOS blocks the app, verify its source and use Open Anyway in Privacy & Security.
    https://support.apple.com/102445
  EOS
end
