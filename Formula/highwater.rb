class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.2/highwater-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "d361400e2fa481d0ef0e8c86601bbff6ecefbdc9149cbc523a42f5b924dd1d9e"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.2/highwater-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "9043d0bb170ed2fb230c7364768ec27f88cf1f4756c3809ebef31d3bcad3c9be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.2/highwater-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a360722bbfb0586ea4db8b51efeac149329bd49cc68920bf28ce8399de7fd4bb"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.2/highwater-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaaf9c7d1ad4e1b7adce22f71e1ba7326f44e671be1d1aa49e30afdb7fe7b7a9"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
