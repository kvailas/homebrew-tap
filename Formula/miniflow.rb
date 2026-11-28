class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.1/miniflow-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "f59dbe40ebbd2c648275f1dcd72e99ef675cb019d45b0be36dfcae402921fa74"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.1/miniflow-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "791cfb798f2b74abcbe5030ab0eba1316bbfa7fe29ba10582560125bd5e93b8a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.1/miniflow-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6e435186442e9e7051ca4eabd1655add26cdf78f4ed040dc8a5298e00ce611e"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
