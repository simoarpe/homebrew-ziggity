class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.62.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.62.0/ziggity-v0.62.0-aarch64-macos.tar.gz"
      sha256 "11399e569240493b9cdabbe1c4eaccdd2205a123b8d26ac34c08be75a8f95b8a"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.62.0/ziggity-v0.62.0-x86_64-macos.tar.gz"
      sha256 "8468898fe3407c4bc8b1eadc41ca2fa6a178d24fb36f04859c9aa92bdc3443c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.62.0/ziggity-v0.62.0-aarch64-linux-musl.tar.gz"
      sha256 "76ed47c4f1d5620866c46b23f2f21661cff086edcedcce65a47e4093ed03c37d"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.62.0/ziggity-v0.62.0-x86_64-linux-musl.tar.gz"
      sha256 "eb65f54e399ee2bf479e21746b5b54b268a8a365fbf3492310860623612503c4"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
