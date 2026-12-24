class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.11/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "9346d907d4fd70c7c50819a081d6ae9028c8db41312954efb8db55b1a08d007a"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.11/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "7b40e1cf497557643b39b52f56078f7ad9468bdf4c24f5741475831b80b6f973"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.11/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1b154be615348794ef26a7957bff8cdbe81f5c0ba9318f973fe1eef7c2bd130"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.11/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9cc05ed332feda63a2b57ceeac60d92b20dfe4b42073b0d274b3fd54e93e2acb"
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
