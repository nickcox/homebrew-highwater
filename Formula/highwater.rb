class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.3/highwater-1.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "fb9c7c4c821e60023a030d9345b7a8850bba1afec1c7bbeb617695f467e6304a"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.3/highwater-1.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "a043969e189b93a5b146a4423163a58f586be64d65a1787097b18c74753e5ac7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.3/highwater-1.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d9c2e19cb18986e1678fa1535c5dc2dbd1a5718c56149ca920e2b73e5b01c05"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.2.3/highwater-1.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbb216e3ebef75563a5e36844ec1c94b85bc4f7a8dc6c1642d454038e54902ad"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
