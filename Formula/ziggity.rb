class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.64.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.64.0/ziggity-v0.64.0-aarch64-macos.tar.gz"
      sha256 "cc40409bb2cfed517962a13b1b43361b6d3124d5e75b432f08cc02cce506ff12"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.64.0/ziggity-v0.64.0-x86_64-macos.tar.gz"
      sha256 "737f082a6ea813bb0efe7c5c32a85d5dff9cf8ca6438ba8b3622457e37af4862"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.64.0/ziggity-v0.64.0-aarch64-linux-musl.tar.gz"
      sha256 "b8f8c5ff3f978932396d533465b94fcbb850437520fa184b060e0a61f4320d3e"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.64.0/ziggity-v0.64.0-x86_64-linux-musl.tar.gz"
      sha256 "62e58eb56066cd0e5538e8f94a10894dcf9f047f63a8e3103540924fed8be8a6"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
