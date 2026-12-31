class Highwater < Formula
  desc "Local viewer for how coding-agent sessions use their context window"
  homepage "https://github.com/nickcox/highwater"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.3.0/highwater-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5bddcd136fb84cf017436367419552e86e0ec26e255ce93c39bde7aeca746eeb"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.3.0/highwater-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "81e0f430edb8bb78548e6a56ce42fb8598b83da97ba9b061e8ae24d1caa57aea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nickcox/highwater/releases/download/v1.3.0/highwater-1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abfa7b184d91c189b9cc63ff1e410444725b898ec20aa6a6fa674cd917336fd6"
    end
    on_intel do
      url "https://github.com/nickcox/highwater/releases/download/v1.3.0/highwater-1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25a461bbcbb445e62eacc6843b55bb931fce1ae08fe8ec27596e2a9154c4fdb2"
    end
  end

  def install
    bin.install "highwater"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highwater --version")
  end
end
