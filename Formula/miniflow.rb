class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.0/miniflow-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "bef8770b7881323a8d3c47d9915c02adcd325ce1912c5345ba194f3a15beba9a"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.0/miniflow-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "84bc28c6d7baf433f673bf792dec1e1aecabbb7c17d191a3b8b10f374404ba87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.1.0/miniflow-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f167cbf6d608c92599e93ea0bf25631471f1158832abc03632a8259694be80a2"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
