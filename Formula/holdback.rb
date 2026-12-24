class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.5/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "3a820de86844d464e54d97bcd63c0979683c8c35d60d9c172f75483397e424d0"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.5/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "e9de014645a109e5be31aead591b5e48e4d2dfccec391919e21ae60606fdacbb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.5/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a70960efe0bc38e4d9fddaccf88d5dfaf745453c7b09e5e07badcf21576b26a"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.5/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3540a562ae8805019b20c9d2c9672ad9bdd4e850d4c8c94765ace1329d130f6"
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
