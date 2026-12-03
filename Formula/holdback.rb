class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "93445f8a5214e80b27fd469a910b0c9e11a9f0c996acdd5a5ee0b8a1a648b118"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "180f2b621c8a5d673e4c47d7972eff35ed49844894e8597a9fb6e13fad2b6dd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d942bbdbbe9009df8dbdf9d1a779cd4d8f5296444978baa9b6c3f7d1467342d0"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.5.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3aa78da2dd7b4df137e10bc842541087bf3edd61cea3371e9da53ae62ec63b15"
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
