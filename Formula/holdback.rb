class Holdback < Formula
  desc "Local privacy proxy and oversight workbench for coding agents"
  homepage "https://github.com/Daveyuwang/holdback"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.7.0/holdback-aarch64-apple-darwin.tar.gz"
      sha256 "f363783012be98f899ba8302100571e5364bf3213d275d2e31672715553937a8"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.7.0/holdback-x86_64-apple-darwin.tar.gz"
      sha256 "31135820fa9d8ab6b89628bb60272d6171861a5031ccebb414bbdaef7bc62dd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.7.0/holdback-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aca508206f059f19dcb6e0ecec333a4ca3ae8d4ce477bd01d2dac24650a31d9b"
    else
      url "https://github.com/Daveyuwang/holdback/releases/download/v0.7.0/holdback-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18c72fce9a530d5584030a5924f153814e74e9a79b4da5f0e6f429a43624aac0"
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
