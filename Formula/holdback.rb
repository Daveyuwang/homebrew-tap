class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.2/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "627270180dd3e7091283258eaee11a9f6454da7d1d1232248b92ca6c28ede1de"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.2/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "c2aaee49d92c107738264e69eba0d1895fe633f6597091beca9da70cc8a2d924"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.2/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0aabbfe94b3b121fe559927c423dcf3c088d330436e1d03ecc8f5e2927c14987"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.2/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "152b0348e32bf7cd2529614c6a9d14d510426ac6ee6279424e9bcc15e81a194d"
    end
  end

  def install
    bin.install "holdback"
  end

  def caveats
    <<~EOS
      Try it in a made-up project:
        holdback demo

      See what your agent left open, inside a repository:
        holdback

      Keep private data on this computer:
        holdback init
        holdback doctor

      After an upgrade, restart the proxy in the background:
        holdback service install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/holdback --version")
  end
end
