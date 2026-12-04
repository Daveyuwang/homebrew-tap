class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.1/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "cb47be66f6fd70da324fd694366c7626ce7ac7d516a590128417dafdb9db5d70"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.1/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "59830fc9993e9ce508d736bd2ad3950d5a3617fdd6580b161b54b15b44ebc088"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.1/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e2b07b9b410ed0ec6f1a61587f2bbf4290b2849aa2c1eecb5fc9346fb8d72980"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.1/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d4696c8762e9f27c1331cfcc57e836d1204e7a3575e38ae0573272f5c21f01f3"
    end
  end

  def install
    bin.install "holdback"
  end

  def caveats
    <<~EOS
      Inspect your latest coding-agent session (no proxy required):
        holdback watch
        holdback audit

      Configure outbound privacy for installed harnesses:
        holdback init
        holdback doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/holdback --version")
  end
end
