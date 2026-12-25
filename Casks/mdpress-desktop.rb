cask "mdpress-desktop" do
  version "0.40.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "30ffed8b40824c1ac19f890bc472ef4c2a16dcb8e83e1c37fd209fac14068184"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "c4e128edbcba4f5afbdcee3fca8ede23564877f393625d133d7967fe55e4ec00"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "e4b0a0c9f21a327fbff8b96d3867827c37b878602d5dd1b97893073aebeb8f28"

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
