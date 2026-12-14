class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.1.0/izlisa-macos-universal.tar.gz"
  sha256 "1a2c6919fa50f26198a5185eecf5058a982c22111b1fffdbb68dbb17289c4d37"
  license "MIT"

  def install
    bin.install "izlisa"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
  end
end
