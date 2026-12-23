cask "mdpress-desktop" do
  version "0.34.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "be98deeb94c05747a03e160c43bbef8a25e6c0154ba5412520fe09a9df380b2d"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "7395176335b3e7ddf43c351d361ed59e37569e75371abee3a5277764fe00a20b"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "17f662e9ebf706ef039ae934d5f8d2922cc703e521f651759a116da9e6db4447"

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
