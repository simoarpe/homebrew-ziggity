class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.75.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.75.0/ziggity-v0.75.0-aarch64-macos.tar.gz"
      sha256 "a024b8e4c7d6c638eee226cad8d7001915bb6bb967b576b4394c9221d1355f6a"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.75.0/ziggity-v0.75.0-x86_64-macos.tar.gz"
      sha256 "814dc34f31d9936bf63f05059e3a4fc348641798684f4481ca66b39b03b06fb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.75.0/ziggity-v0.75.0-aarch64-linux-musl.tar.gz"
      sha256 "5f805592b341190539276a7cecbfe7f3d7bf084a522d6cb069561d4ca8f50b85"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.75.0/ziggity-v0.75.0-x86_64-linux-musl.tar.gz"
      sha256 "42d95f56693d1053ccb2d613401dc5af080108d51a2bf9a7be1760e392550054"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
