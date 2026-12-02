class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.73.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.73.0/ziggity-v0.73.0-aarch64-macos.tar.gz"
      sha256 "b759c78fcf79644f93366ee4568e9dd3d1354e4745b604d323a960a821febdcb"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.73.0/ziggity-v0.73.0-x86_64-macos.tar.gz"
      sha256 "2c51ab798695a75eddad1d9bce61b63c0fbf1c9aae39a73ae334d112825c0c73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.73.0/ziggity-v0.73.0-aarch64-linux-musl.tar.gz"
      sha256 "01bb1c7c4e3c4679e87d4870a38f140de8960417fdf8356e388a54ae99115e8b"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.73.0/ziggity-v0.73.0-x86_64-linux-musl.tar.gz"
      sha256 "5c8bb28ad99de0e8edb55ad2dd1999fb6cbf4a7386ac1d91c18539d7d6197efa"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
