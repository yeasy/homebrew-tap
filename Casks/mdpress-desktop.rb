cask "mdpress-desktop" do
  version "0.42.1"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "aadeba35e9e616b8b29099cd0d895be2b4b5ff6eb09ccd902b04123919c6660f"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "f158a15378f6c39c4d11b5ffe52a62be5a44b84c1e9022a4e43a07e31706c311"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "410c8062c331dbf5d1aea4af4c8550d7db8de1bac04d90957279e5855ede342c"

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
