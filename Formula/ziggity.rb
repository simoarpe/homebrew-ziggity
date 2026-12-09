class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.74.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.74.0/ziggity-v0.74.0-aarch64-macos.tar.gz"
      sha256 "484af2c00669e3203eb772c1bd1e1a43e1b2eb628ea694c7774b5c10b4fb331f"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.74.0/ziggity-v0.74.0-x86_64-macos.tar.gz"
      sha256 "6cadfdf63dedb296e813257cc91e4060bc201bec061c8e02bb327bfd5595364f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.74.0/ziggity-v0.74.0-aarch64-linux-musl.tar.gz"
      sha256 "78ce1b9b4abb8158373bbc5fe9c745e734f2d924999811e57036ca83348c939c"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.74.0/ziggity-v0.74.0-x86_64-linux-musl.tar.gz"
      sha256 "c6b4a6fcc1df3e4161ee5dea386422fe48a1bba4343f495fd9a0b438eb221fab"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
