class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.1/highwater-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "78c9c105f68d74965d48182d14df8e55cb8a8dd3aa446d36c9e5d786e2becb60"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.1/highwater-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "54e9ca7159abbdfb3288e762f0c618b0865907c680627c4e0fe78050e57b2699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.1/highwater-0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "491626474b29ac04f25f7ba29f89de8d359fed0a8343ffc414a01d3605b3cd0a"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.1/highwater-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f93a0d693d6eb45645cb7ebacadce50c150b709675b62314863eb75268ec58d8"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
