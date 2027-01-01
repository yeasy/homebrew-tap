cask "mdpress-desktop" do
  version "0.48.0"
  # The universal ZIP. mdPress 0.30.0 and earlier read this checksum to update
  # themselves, so it stays the first one in this file.
  sha256 "cfe57b7a2de426d75be77b0e4cc2f6e8393ae0932367d1a31a435134a3c1f62c"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}.zip"

  # Homebrew lets these replace the lines above, not the other way round.
  on_arm do
    sha256 "aeb3f8fd331fce43f2034b0c3b7d5db392f27181ec79498d7655c855e73e94c3"

    url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdPress-macOS-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "a8127011d6de8e12415b75bbb3ddebcada3a994bcbe1373b75a4ba7a84a955ab"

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
