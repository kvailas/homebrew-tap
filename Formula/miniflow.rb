class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.1/miniflow-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "fa2634105c9ba6f840c2d8c466fd5bd45461b948fda7f49fdfb28bca78fd4396"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.1/miniflow-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "0dc918f79e3dbff170d903eba251ec63e1305bdeff7b8b9d0c6e40de270c8d05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.1/miniflow-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01ec7d099d71a892392218f0950d24c3ff7a80acdf0c3ab57ceab7c8ce7bfc11"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
