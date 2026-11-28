class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.0/miniflow-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "59230e703a480bdde9a0ea91b3d597ef7f994924d8b01866df476a2c735d47c5"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.0/miniflow-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec00032d6a41273ffbfea9624f252fb814d1a31ccdc2c4068e213936129364be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.4.0/miniflow-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "541400ee55f7a4cab7b36d328180a23fd491238ddacfa2128b87571421828d25"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
