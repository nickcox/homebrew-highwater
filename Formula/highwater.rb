class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.0/highwater-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "b66e239fa904056d9b1ccc963630af1aa4591ae098b7e6abfd54ccb6ac965a66"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.0/highwater-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "4cb43d142bbfc7602613814ad78d74706a6d735b00d613c5cb103239c12f47a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.0/highwater-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27ecd44b51db20d8fcc40eb0b3fa078fa5140fa76dd4c590495e3fee749df3c9"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.0/highwater-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f0e87e97b8c22b123672a39aa8c3a16c524a06c2185e074d984ff5738a5da4e"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
