cask "mdpress-desktop" do
  version "0.16.4"
  sha256 "f3e95854e42b30bf5f608e76286a572d792eba6d6f7d65ce48648124a56f7ccd"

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
