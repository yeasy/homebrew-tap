class Mdpress < Formula
  desc "Read and publish local Markdown projects in a native Mac app"
  homepage "https://github.com/yeasy/mdPress"
  url "https://github.com/yeasy/mdPress/releases/download/v0.14.0/mdpress-0.14.0.tar.gz"
  sha256 "b9b5ed10b3b828b7fb85d7349497ab99ef64f2d6218048df53e848bcd81ebf2f"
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
