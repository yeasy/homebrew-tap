cask "mdpress-desktop" do
  version "0.16.2"
  sha256 "749e91f51993eb95f7ea945107164bd3db235a075d1483dfbb4cab8e1e04b330"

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
