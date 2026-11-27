class Miniflow < Formula
  desc "Tiny, powerful workflow automation engine with a local web UI"
  homepage "https://github.com/kvailas/miniflow-releases"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.0/miniflow-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "bb38cbbf2d1efdd24a4a55d1d8254b485fd077da2259f0bbe6aaf6bd20d43c54"
    end
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.0/miniflow-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "4427d55d93554d83d11138f2f88c4e360b9c70acdd70652ec386a0e355cb985b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kvailas/miniflow-releases/releases/download/v0.3.0/miniflow-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cf981d105e54bf74ae0785acd90bea6bcfef56f1dbfa93c9d087aabce09057c"
    end
  end

  def install
    bin.install "miniflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miniflow --version")
  end
end
