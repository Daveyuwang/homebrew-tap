class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.3/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "203ea784183656da26fdd02f634bcc6dd7aa32a12251f9a87892a89036ef9c83"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.3/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "80b11912a92fe1cb85536dd4812ac2a27c77c46faf70195841b34f08072d889a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.3/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db8b4c155dc4cd45965a0b8125ea5d2b91059d9a64b3f645fb9ad95e8098ec79"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.3/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26a3f5c7109c10dfa022305ac6f0a8cf2acecf6e0c822e1d18c35c533b88b3f3"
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
