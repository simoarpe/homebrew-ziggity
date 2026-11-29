class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.70.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.70.0/ziggity-v0.70.0-aarch64-macos.tar.gz"
      sha256 "13fa27e6a7fe3c0eb0fe6f5b29b73e9efeedfbfc4f7bf013035795a97cbae816"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.70.0/ziggity-v0.70.0-x86_64-macos.tar.gz"
      sha256 "3145e31dd3ac8a3766ae03e56b397bff1cb8d73af490e450f37531915d7745ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.70.0/ziggity-v0.70.0-aarch64-linux-musl.tar.gz"
      sha256 "efbd55fcd3d66083138d71a70554b15dc79d6d9264dd8f394b8a838da07d34d9"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.70.0/ziggity-v0.70.0-x86_64-linux-musl.tar.gz"
      sha256 "6fe6b6e76c9b7f4a7211dd7e1eae3eb7e59a0849d6098dfe54ef132f738069da"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
