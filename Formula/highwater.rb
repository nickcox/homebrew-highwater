class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.1.0/highwater-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5a30a13c684d909ab4e361c080905776286c318221a2753349b13ae0d0276029"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.1.0/highwater-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5c33f1b1a9c92badd8dabec1d780db7c2218c0f7b3e19f2d28c3cb7a505679d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.1.0/highwater-1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63204cdb5ee0cfd80005248451d286687d9c48e7ed9af3dfb1338ee8d8808ed7"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.1.0/highwater-1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bc0f9b1cdaee0cc534a1e9b36ad1a8064689de3e1bc21c06f3a36203c7bfe60"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
