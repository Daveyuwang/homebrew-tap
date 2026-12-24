class Holdback < Formula
  desc "Shows what a coding agent left open and keeps private data on your computer"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "52276bfd3299da7ec2ea959aa5868e4226ce6b032fca59db2fb85a0c6f5a0a53"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "8f2d3eb24eeab59368eb07e414041ca16abfd055d4ee4e1a4d8c829da73f56ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2e9aae44b6f2d95801dac23d4228271a8dc7bdfec9581c19b48bec4fe7abfab"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.2.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e1740fae0fd314c52f3ac46bde9649711f9ab16e4af82ae538703afc776c75d"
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
