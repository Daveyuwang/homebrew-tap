class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.1/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "9caf306f33445190e11c962fab5cbba671b812e98e228b646aa1e96aaa26fcf1"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.1/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "116f965313304c8d98260b5b9ffda0079d2dbfa102cd5dfdc9159fee1285b7ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.1/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9bdbb0e939f8fb162d1c21277d91946a280290f6e150898a512fba2a5ebb328d"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.6.1/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b536bef53f03216ed722b5bed396d232e655c83dfda754750a8ab57c0183fee1"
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
