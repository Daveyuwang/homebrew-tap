class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.6/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "ee66f6e0d9ab86d1d52c0410951ba329e2b7043726e71eb75666c36b79e52a3d"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.6/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "ef7904fbf645fbabe8c91d77f6fc3758394d07a5430332625cc33566976542dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.6/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "327fbb8c9831d7d8d83ef6d990400d664eeb347453bf57d7698a6e1210d623ff"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.6/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "982d406eb5282a40f0677bb97e20f0f7c6674529a5c155d0f93b0fb3ad61d64e"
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
