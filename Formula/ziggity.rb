class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.72.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.72.0/ziggity-v0.72.0-aarch64-macos.tar.gz"
      sha256 "6b31063fc38f83570e9d69433b035f37c7b2523788330ba6ec28f1a5ea8bce2f"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.72.0/ziggity-v0.72.0-x86_64-macos.tar.gz"
      sha256 "3401c306c6e5c1ba79da0970b9696680652a70442ca86ad779f89f1e0aea1cf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.72.0/ziggity-v0.72.0-aarch64-linux-musl.tar.gz"
      sha256 "cff6e16d7ea4050f2240386cdeb3bc6e46d99c9887af5cf557185c1ef6203c9a"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.72.0/ziggity-v0.72.0-x86_64-linux-musl.tar.gz"
      sha256 "a72069b541d209156f2191eecc4fdabf8851a7f3a8cee6eb99c5d069ebd2e435"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
