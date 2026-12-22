cask "mdpress-desktop" do
  version "0.32.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "d00743589a4ae0f9e1ffdace62a68d654e5ecb5dbac5b1b9c041d7d967ed137e"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "1a2ce12540dcacb6fc4bc2902c3013db99be036ef071e2568eda05a7557e0dcb"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "b612e94775e994643e60d44f4351da0c93f4cd244e5cb8d3d6d0842cfe45495c"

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
