class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.0.0/highwater-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c40adc1f9fe0ca742745c023b81df3d8dc5c671f7983717a56cd34acba8e662"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.0.0/highwater-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d4ddc4c3cb4acfcd4036fb85606faf85c20e34acc1b640d5371b26fe2f6ed54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.0.0/highwater-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5daa5393ce398c2bbb0691d1fa05a78053ef3978554bf896f4079964016fa24b"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.0.0/highwater-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0aceaef476dcc9650547ec03ab3ca8aa3f4f642dfc14317ba30be18ef6ecaef"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
