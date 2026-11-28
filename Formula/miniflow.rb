class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.4.2"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.2/miniflow-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "853aa732cf72e831eefd3df046725e0765888b090ce5c9f798648838d4a86262"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.2/miniflow-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "573a5a2c5213b60c18edc0fcbf7d5e33473296f982346ca5a56f5cbd8735e71f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.2/miniflow-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1019e856b1886053d1f2f87ec6ba56116e003959d7f8aa012ff90532fad9fa95"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
