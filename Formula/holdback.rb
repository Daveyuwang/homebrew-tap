class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.8/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "51c0e5b12f88626b357b48f14c958592040250e4c67eee89c97c08891a04db06"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.8/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "bf2eaeebdb9e078b286d0bbb7104937a787be0bbfb8b5836eb660f77d3f5c96c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.8/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96eea6655907ae48d43045143e0947166b5e5ae6dd52c0c61dac9259152aa069"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.8/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9bbf18448b280f9ca28d0f260e9e1d255f4d93341048819486cabf48089175d"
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
