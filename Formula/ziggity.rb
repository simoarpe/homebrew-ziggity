class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.66.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.66.0/ziggity-v0.66.0-aarch64-macos.tar.gz"
      sha256 "986a43c8be5cfb352d0fb72e179f4fe9d9d7d3244086325f0c4b9744ee11c98e"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.66.0/ziggity-v0.66.0-x86_64-macos.tar.gz"
      sha256 "76f11be81c374afe51bfce10796f05cb0b954326e9ec28175a731d57fcf6c51e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.66.0/ziggity-v0.66.0-aarch64-linux-musl.tar.gz"
      sha256 "68656b1be152f13ec182360e44505a27957b9f597d4ad032d7a6e7a66ac5b367"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.66.0/ziggity-v0.66.0-x86_64-linux-musl.tar.gz"
      sha256 "a2a09b2956d0b20340133b289b33b24489ce146eda760e6094d7c901f24f3c33"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
