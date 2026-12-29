class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.2/highwater-1.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "ab4d2df31b3c5e2b185e545ac2a7058d8cfd4ae033575f1eaecdc0b07ca1f4ee"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.2/highwater-1.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "1ce58f88be265731ab65de6d0b0789e2eec6d759ea240347392e0597c31bc380"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.2/highwater-1.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad98726e2d8d1c63bf1464d26403283955ca9a6805735420167189796a1b65a5"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.2/highwater-1.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d78ca70eb291eae942fec43141cff01cc4ee741d31d078b7c8bfbdd761a8ce25"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
