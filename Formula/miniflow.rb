class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.2.0/miniflow-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "359a31b5d4ef6a528e4f1eed2b34c4a119fb93193495dcac2136375a757a69e8"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.2.0/miniflow-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "0b30a5cde8a70e7c4db661147e6f716df9bb0f2d0e91c6731953f79ffa6a2bb1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.2.0/miniflow-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "980709d4976a17cb2767b1d7e01dc6a83e66a934f5449db0fce295f69c8df8fe"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
