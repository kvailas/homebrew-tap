class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.1/miniflow-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "57e41eeec4683701cf31120299ab69effd95dad858ab169a87997fe21b6a1d67"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.1/miniflow-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "b45d2b80f546b1031ba0606d5f4e9ca00061b9c4635db062a863df2ba858051d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.1/miniflow-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "183a0c339d2cd2e1a046bb7c480d531637466ed4eafc2b3a0ac18dc0ec022221"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
