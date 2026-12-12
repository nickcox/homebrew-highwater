class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.9.0/highwater-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "8eae6cd6e9474494d218c91e740110bf92252fa7e83f941e800fe4aaf6d0b12c"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.9.0/highwater-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "364f8f1eea0a88feda0eb55eda89b281883d7c94f1c65c9a71264f864f4057c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.9.0/highwater-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed1f8ff919195d94b3a52b0b9decf063318da95988c79ef6b493e5f0355c70d7"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.9.0/highwater-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "284d9aae2ebde13b447aa490eec9e9b3499df786391fb71393bdd9f71a294f46"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
