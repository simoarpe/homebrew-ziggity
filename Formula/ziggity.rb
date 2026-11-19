class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.63.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.63.0/ziggity-v0.63.0-aarch64-macos.tar.gz"
      sha256 "b969e08458fdd1d4283c56b67defa3ca02fed3c2b8a9e2aa21db3a0e412b6e8e"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.63.0/ziggity-v0.63.0-x86_64-macos.tar.gz"
      sha256 "ec85fadea51e809f81fd00f5af92feacaaeb58e2ab0331f0365d2f9be70cb5ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.63.0/ziggity-v0.63.0-aarch64-linux-musl.tar.gz"
      sha256 "0e8cc13cfe3ef1e768f083f993ad445d067fe9f96496171673de7782f7a3f628"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.63.0/ziggity-v0.63.0-x86_64-linux-musl.tar.gz"
      sha256 "4593a1b91cec2bd47673f147af3c23cf66c0abdff0c726bf2d1fc4c220d1955b"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
