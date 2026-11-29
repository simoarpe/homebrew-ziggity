class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.68.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.68.0/ziggity-v0.68.0-aarch64-macos.tar.gz"
      sha256 "462539051cde49287d3de53d9d7caa4eba3140d9ea53e2e1232779abc32296ab"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.68.0/ziggity-v0.68.0-x86_64-macos.tar.gz"
      sha256 "22254b270b3b15c113bfefb77248feb8b4e7f150ebd0bd7251ec9cfc3616ae76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.68.0/ziggity-v0.68.0-aarch64-linux-musl.tar.gz"
      sha256 "a71d61fce8f9d79ec4efeb485b433d3c7bb203935b5996c214fc98d31fd26077"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.68.0/ziggity-v0.68.0-x86_64-linux-musl.tar.gz"
      sha256 "0fe2e81e29127fc249908126885c88c4e18bd6124b4b73be78386a2a5b63c9e3"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
