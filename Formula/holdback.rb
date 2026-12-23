class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.2/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "0e48f03bcb8091070c047ca75f1084cd7cbb179a21b7ddfbbbcfb49135bf78d4"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.2/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "790b6da3d1d2da4c59eebeeee4bc246d3bc4084c9008131669bfc04f4274fd54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.2/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4386cc7e7c30082952658bc81e7d6a859d70aa64fb43066023efec1431fd4e85"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.1.2/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9849b53be2143bca06be19eb888074862c49385f48af3bfef9696e218aa55ace"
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
