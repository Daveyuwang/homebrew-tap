class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "8ddf8b050a1a2406de939d4b590de7578dbd28b6e55c93b7712ed510247014f4"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "ae039ed5c2370aaa4de6d96f76435fa0e90d474cc6fb19911c818cee8d18a11c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "177ff12065388cf189cddb097236cac26b40f5c77b328a3204b51bb4591e730c"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b7a0cf43fb45272b9e17b7d7ac431270754fec4e6cf241fe839d314632a1e02"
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
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/holdback --version")
  end
end
