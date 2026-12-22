cask "mdpress-desktop" do
  version "0.31.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "9416f8feb0ecd47226c5cc3d4d1bfc88f3519d3dfd9b2c7a503d202e3879fcd3"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "f73a94aa2bf7ea5f1309dc0103c9a243dd2c3923356b77fbbc4ef61870746c1f"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "7a7017426ec613236d91d8dbc4879dc279c49569574ac80ede7084a3e717d1b8"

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
