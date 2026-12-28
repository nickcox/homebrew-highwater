class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.1/highwater-1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "71cfbbeec90e0ed5377e7b649d16f3190d5df4983e312e58fd67c86dfc600c4f"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.1/highwater-1.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "efc6c605e72bb47152df144be668e3f122c24d56378f989b79cdb78d64347b6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.1/highwater-1.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b8f40997046b15c23e8ab72c1df61135603849e2dd77c925122a705f4b8a7c5"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.1/highwater-1.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4437105b77c1a0c8da3312e2b69454792daa8b7a24c8522c378f72ed5423ed3f"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
