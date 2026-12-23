cask "mdpress-desktop" do
  version "0.36.1"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "f60940e71f0b6a538e0fe2530ec9e070607585c99f144efbaab3653a28423a16"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "0da8e4337d298884190570ba9340f4717bd1a11099ddc36572fe514987d77b58"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "b631f629ff295cfaf140006be028620499811c7a77fa139609f21c9ed63601d1"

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
