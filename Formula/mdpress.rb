class Mdpress < Formula
  desc "Read and publish local Markdown projects in a native Mac app"
  homepage "https://github.com/yeasy/mdPress"
  url "https://github.com/yeasy/mdPress/releases/download/v0.16.4/mdpress-0.16.4.tar.gz"
  sha256 "f3e95854e42b30bf5f608e76286a572d792eba6d6f7d65ce48648124a56f7ccd"
  license "MIT"

  depends_on "go" => :build
  depends_on macos: :ventura

  def install
    ENV["MDPRESS_NATIVE_BUILD"] = "1"
    system "./scripts/build-macos-app.sh", prefix/"mdPress.app"
    (bin/"mdpress-desktop").write <<~SH
      #!/bin/sh
      exec /usr/bin/open -a "#{opt_prefix}/mdPress.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Launch mdPress with mdpress-desktop. To find the app in Finder:
        open -R "#{opt_prefix}/mdPress.app"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{prefix}/mdPress.app/Contents/Helpers/mdpress version --json")
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", prefix/"mdPress.app"
  end
end
