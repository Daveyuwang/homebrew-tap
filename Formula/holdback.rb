class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.1/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "9222abe9d04acc1a259657b37ba445e11d94ff0c5e8ffaca0010fbb368e10a95"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.1/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "0c1e0b0a0409cdabf90ffac3483b66e1d6a3969089f7b37b74cd57db312e7ec1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.1/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bbbad64c9a93fee24c2e12a31be25797d00f7a44827fd28628548a568488fd3b"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.1/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc83dea799c0dc895aab1c364da346ce96547b16ffab467ba4985c5546f9d5e9"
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
