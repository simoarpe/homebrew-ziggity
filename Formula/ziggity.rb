class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.76.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.76.0/ziggity-v0.76.0-aarch64-macos.tar.gz"
      sha256 "420c858eb115516e1b8276c818d0bbc32e1aabc87ac2eab42fc45a826b1e0b94"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.76.0/ziggity-v0.76.0-x86_64-macos.tar.gz"
      sha256 "84fc397fcfe7473bb72dcd4b2e82c8937a8f668e68a7dcfbce41d353c292f87b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.76.0/ziggity-v0.76.0-aarch64-linux-musl.tar.gz"
      sha256 "b211fcc69e6304dfd8ee6b0e50c5a3b69b7de424ab1ee915f0ca5075ec33ca2d"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.76.0/ziggity-v0.76.0-x86_64-linux-musl.tar.gz"
      sha256 "9c18da242c5e0c80e1f7227d0cfe3d66b7d33f951c1eebf6dacbcd131c69e97d"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
