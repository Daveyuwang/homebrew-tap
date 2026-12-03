class Holdback < Formula
  desc "Local reversible privacy proxy and hook layer for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.4.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "040912b1a47b349334c2bdcc1ef77e0e92be5e12c4db8e62de9a7e58497c444f"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.4.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "b2797653baad37f34fdd271af710d487cc62c5a50703bfd75c51b4cb4a578e7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.4.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9084e0743d8899f71079d0ab05720c7fa6f453c559f19ee6713511fd82e7970"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.4.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09eb8738443ddb0fe06a04133639572810166539b6f43fd59f38d5383507feb6"
    end
  end

  def install
    bin.install "holdback"
  end

  def caveats
    <<~EOS
      Try the local detector (downloads the ~115 MB model on first run):
        printf '%s\\n' '{"texts":["Email dev@example.com about port 5432."]}' | holdback spans /dev/stdin

      Configure installed coding-agent harnesses:
        holdback init
        holdback doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/holdback --version")
  end
end
