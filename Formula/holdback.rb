class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.0.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "e996cbf2e1d8487cba190249c1c9d955378c96017714544bf262cd647ee0669a"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.0.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "971326de7bfa6900098ea33d4f78d84905df4e93d4572d85896b0d1b3f5bc21b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.0.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a96520b596e61afbdc469b546c28c47785a2dba22ce90d6b3040935d4ece6071"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v1.0.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25eb0f7e327538574c5d9424144bb68684426eb9f4e0223fd00e0f74e635e50f"
    end
  end

  def install
    bin.install "holdback"
  end

  def caveats
    <<~EOS
      Inspect your latest coding-agent session (no proxy required):
        holdback watch
        holdback audit

      Configure outbound privacy for installed harnesses:
        holdback init
        holdback doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/holdback --version")
  end
end
