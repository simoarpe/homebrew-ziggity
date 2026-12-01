class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.71.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.71.0/ziggity-v0.71.0-aarch64-macos.tar.gz"
      sha256 "d969c1cbe988e40f785a96228ff148b961dc1663768effa9404754b5b7edc661"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.71.0/ziggity-v0.71.0-x86_64-macos.tar.gz"
      sha256 "69130bc4f2f0cdf7735ad5b86cb216693cc6adf0630d3202c233ee2cb7e59bcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.71.0/ziggity-v0.71.0-aarch64-linux-musl.tar.gz"
      sha256 "082252b943c16a04bb4e82e4088baef8628c9019308b1ea3ff4e20acc18c96bb"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.71.0/ziggity-v0.71.0-x86_64-linux-musl.tar.gz"
      sha256 "197838dd333f9d91406874c3e2e474c883524b60d7956196817f6899ad7f3b64"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
