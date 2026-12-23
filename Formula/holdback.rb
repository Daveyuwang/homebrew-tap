class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.4/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "64ed3234ab0eff9024da7778f2eab74a6ec7e79ee8f42749736abf97b8d91808"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.4/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "7f7c46d954d4e4fdaef0a8929859f675000d1fd7254df232b31e8fd314f1952b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.4/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e173b67decea3798fd1ccfc04d881aa3966af5ae9b3a3fb48e39209ffa38778f"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.4/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3922c171bd111605d97be1e181faadb8f134dc80f9af7bfb2b5d6fef3531bbee"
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
