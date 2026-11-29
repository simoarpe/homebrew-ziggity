class Ziggity < Formula
  desc "Terminal UI for Git, written in Zig"
  homepage "https://github.com/simoarpe/ziggity"
  version "0.69.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.69.0/ziggity-v0.69.0-aarch64-macos.tar.gz"
      sha256 "8a0c4b2fe6259020832a575f545d9c6ce61a34431706f23231ec41e7b57e995b"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.69.0/ziggity-v0.69.0-x86_64-macos.tar.gz"
      sha256 "9da60f3beb1e6a57e87af6ef759723603307a569ffc343064c2ab7a46eef8563"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.69.0/ziggity-v0.69.0-aarch64-linux-musl.tar.gz"
      sha256 "c24e31fa07437bb7641464d7724ce9635258dcbd03f25c418888aa4d18bef871"
    end
    on_intel do
      url "https://github.com/simoarpe/ziggity/releases/download/v0.69.0/ziggity-v0.69.0-x86_64-linux-musl.tar.gz"
      sha256 "f547501787d0b5807b951d8f459e9fa01f8230c7aadc47d14a8a647d765d9820"
    end
  end

  def install
    bin.install "ziggity"
  end

  test do
    assert_match "ziggity #{version}", shell_output("#{bin}/ziggity --version")
  end
end
