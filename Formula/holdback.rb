class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.9/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "7e4667e247ddfe0fd6ae5dc0f677ada42617df61f5a23ec5d0e80bd773eb9789"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.9/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "db871a2d775f661ff97f7f1b5845a4270c9ac62e41d069537f544844680f3d3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.9/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "066389b508af5f1631749592f56b8f33a49377c30954af017840d5d637eeaaa4"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.9/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8fc4e7d679893544c4d032ae86bdcde6ede6be95d5fa5f48fa1f3665e4a15d77"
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
