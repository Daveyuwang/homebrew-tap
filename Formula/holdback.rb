class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "2caf2052982e01e80e9ac5ca241d29f22d4b39826ff373dd29e60560f062538c"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "474b6377b653943648ddbc93f5ae420c1cadcdf246adba250d3b92196424e797"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8638341db92f42cd7e97223dbd4bd6cd41b2cabc4d0e017d34bbd6f448f8b2e"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2dfd67c10c67345b58196b0af182b92c42ba8b16ed50c23a7171dcf79e5855ec"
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
