class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.65.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.65.0/ziggity-v0.65.0-aarch64-macos.tar.gz"
      sha256 "ce99035a4ef0ceea5e32e79c1fd50e1ddfec2ab34792ac6b7fc05d6cbde6a735"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.65.0/ziggity-v0.65.0-x86_64-macos.tar.gz"
      sha256 "c1555ac6bbacbf1b82b67cee50942dbeabb2a8441e7c09fd330f672190715eaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.65.0/ziggity-v0.65.0-aarch64-linux-musl.tar.gz"
      sha256 "41a2dbcb8a169bbbf0a937d5458e881ad7bb24dfb1749b92e2cf670c1ff5b052"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.65.0/ziggity-v0.65.0-x86_64-linux-musl.tar.gz"
      sha256 "c6c00db35afd692aa51c2a054659ff8031804c8ef275a539933018d1b6705fbb"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
