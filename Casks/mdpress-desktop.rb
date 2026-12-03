cask "mdpress-desktop" do
  version "0.16.3"
  sha256 "38f185674574e2ab1e8ff732de26ee8735e3eafb8dba86af3707a03946d3ee82"

  url "https://github.com/yeasy/mdPress/releases/download/v#{version}/mdpress-#{version}.tar.gz"
  name "mdPress Desktop"
  desc "Read and publish local Markdown projects in a native Mac app"
  homepage "https://github.com/yeasy/mdPress"

  depends_on formula: "yeasy/tap/mdpress"
  depends_on macos: :ventura

  # The formula builds the app locally. Keep the Finder entry pointed at its active keg.
  postflight_steps do
    symlink "mdPress.app", "mdPress.app",
            source_base: :formula_opt_prefix, source_formula: "yeasy/tap/mdpress",
            target_base: :appdir, remove_on_uninstall: true
  end

  caveats <<~EOS
    Open mdPress from #{appdir}, or run mdpress-desktop.
    Update the app with: brew upgrade --formula yeasy/tap/mdpress
  EOS
end
