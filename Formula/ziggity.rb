class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.67.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.67.0/ziggity-v0.67.0-aarch64-macos.tar.gz"
      sha256 "1b51788da4a5db5e408d5696dbe4179e4909e672a70e0da60a59c0a08840a1d7"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.67.0/ziggity-v0.67.0-x86_64-macos.tar.gz"
      sha256 "1b95fcbc292104c518e30d5cf422c457b26908e74940b0e9ab0ba6494d01ec95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.67.0/ziggity-v0.67.0-aarch64-linux-musl.tar.gz"
      sha256 "e0adef198358aa4672ab236963ddeca5c85cd4adac15063988dd5c6ad3e88217"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.67.0/ziggity-v0.67.0-x86_64-linux-musl.tar.gz"
      sha256 "6f3f672a6db7fd8b82976a8cac2b4ee8e045412e6d1c953e6537a4b42b093587"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
