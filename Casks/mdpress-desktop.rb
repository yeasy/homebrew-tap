cask "mdpress-desktop" do
  version "0.47.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "f43e8a0c0179067beccc30b927835cbe17936235ddd9ac115c408499046ac08a"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "ae24080b968f6bb004729b4613cced8bed6dddc2d5b10830fb2b2e4a11975c80"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "83c3aff71c18ebe24c0d62b1e7cf897539003283816aa9db73078b6d5322fc7c"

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
