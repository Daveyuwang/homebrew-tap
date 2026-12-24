class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.1/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "77cd29b8968ceb35f9d6d1a8e94ac748a5d0b3a695667d685ad824c5ec9d3a25"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.1/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "ba0142a813536ea7b72979bce928a5d26d6417544945fe284fa3e645447e361c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.1/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b6cdb9de45fcf9bdb3c5c7487c9a94c188d188a36a6d513d3b2d16b6cd1d7de"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.1/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9216a4cb5412020374a1d7e8a7e982d82d460bcb39dc5fdd400ac7f0f1f5b731"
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
