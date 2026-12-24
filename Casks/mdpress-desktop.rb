cask "mdpress-desktop" do
  version "0.38.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "2f0f6e862e4e8f67c53df835f90bbe23022d72401b606db4c76642d721b8df09"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "d016ebca23c66db04c32566e3ee73ab0a5281ea1270991b26229510cb720d6f9"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "4752e62cf0c7629bad19fd49f3c556d2b75280d9bfafbe75f28eb068f155a34c"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-x86_64.zip"
  end

  name "mdPress Desktop"
  desc "Read and publish local Markdown projects in a native Mac app"
  homepage "https://github.com/yeasy/mdPress"

  depends_on macos: :ventura

  app "mdPress.app"
  binary "mdPress.app/Contents/Resources/mdpress-desktop"

  # The app is not notarized yet. Homebrew has checked the download against the
  # checksum above, so clear its quarantine flag: macOS then opens the app
  # instead of reporting that it cannot be verified.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/mdPress.app"], must_succeed: false
  end

  caveats <<~EOS
    Open mdPress from #{appdir}, or run mdpress-desktop.
  EOS
end
