class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.3.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "b0819b93812b444e5904e59ec5c8671ac31f623efa7f1ecf79cc6fb1c56f7ff9"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.3.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "0a76fcf607004463a208faffe357cb0b2de08d16fe45ff9eef243a9066e97401"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.3.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "437087cf6ae6fd9859876809dd14e6998b53fa92bf18ab64d27e48d5d392b68f"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.3.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44c1281aecd043c706a26e4b332fdc7b596e290261b6c6cffdb5bdfd505a8f82"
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
