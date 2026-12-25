class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.77.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.77.0/ziggity-v0.77.0-aarch64-macos.tar.gz"
      sha256 "40e40bfc3c3bd1160865eb5d79b5771f20285a35e56a3a3d59fbada219d97ce9"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.77.0/ziggity-v0.77.0-x86_64-macos.tar.gz"
      sha256 "06c7ead42e6b1eeffc493401b0b85983fd9e6adaf401bfe92530035030ad724c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.77.0/ziggity-v0.77.0-aarch64-linux-musl.tar.gz"
      sha256 "0377a9582e8af54bf2533b3a26c28b1ccae1271878d17468232bae205680cfc6"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.77.0/ziggity-v0.77.0-x86_64-linux-musl.tar.gz"
      sha256 "db93af06e3d626e6803b1a2dc24d21f84943dfa7bd74bb8630438e3f7d41decc"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
