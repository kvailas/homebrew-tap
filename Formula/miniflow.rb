class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.2/miniflow-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "1b3cb1546d6e0ffcaef68ce493277892ed441e88d623283503a6fe348243303e"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.2/miniflow-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "ecefa578d9ce45aeaaca53f47589caeaa0aab85e13ed247465e6d6ab6289dc19"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.2/miniflow-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddfcec58880cb8764211008935bd8e3cbca3614f221c388e0b67a9014e72fbe9"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
