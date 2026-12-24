class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.7/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "5bddfe074783e8e0ee3241cbc75a0f1ad7570deec87f887bd01216b1fe61cbbf"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.7/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "9ce02166b515fec9a7689a2ad7ebadd1a3d52421ec775f6991d3eb0fe5ba0270"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.7/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2d40c8933d956660dcd1c34a903b4926630b126214073589517b8140e28b050"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.7/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20cc9552b4c16d40e42b5374ad171c7a4d11c57dead4a04654548f0484386b97"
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
