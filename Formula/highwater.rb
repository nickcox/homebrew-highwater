class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.8.0/highwater-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "d0d1f9efde479b97b5d81aed6cb2f67c48a07bf078a231f0faffd6a133a41cd1"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.8.0/highwater-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "4145c318c8dce9c356ab1d1cb5c9aef56e727d08b1d7b8d18e33038ab52a77a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.8.0/highwater-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e70a8605c00f002b019590b3dc41f3fbaddb3f972edc7c39431ec4d363cd31c7"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.8.0/highwater-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33210645c9ff1a6eb20529d24e08068e0930c4fba7a024c9dd85ec42780e8848"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
