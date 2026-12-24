class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.10/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "fa4cead51f0dbe819aaf689d2dcdf6a80f403336b46d4db86cd243f164f7c3c8"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.10/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "1f0a747663739bf93c41dd5aa751fe8882fca1251a9df324177412c9b0aadc65"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.10/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6b4f20827be290e2ad4d173424af8e2fb39e2d982ee6bca22d7ff16d9536d7c"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.10/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "311dbb2c57e8b7362ef5790c77135ae7135807992afac1a6ea6c8223cbf19895"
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
