class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.0/highwater-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "984dbfde23f1ab5066c3bb9d02d6813e23e29509057e3921bdc01bee75a23f1e"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.0/highwater-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "2f6c338cf52b326942de2ce0d1428757a313305a233b0ac37a110cbaa0b93a92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.0/highwater-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f935a72bf7c3ad63acc9f204f52347fc9b7b4cd64cec2a6761f3150f543ec78b"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v0.7.0/highwater-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4728b24f207efeb050cc75f4bba330464255da8299fc23cf48b52e098d1aeeb"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
