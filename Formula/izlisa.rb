class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.5.0/izlisa-macos-universal.tar.gz"
  sha256 "e30ff8a82fe6055ffd5e4dc91baae88a307236c74eb58a98de6bbd2df8bc2dcf"
  license "MIT"

  def install
    bin.install "izlisa", "lisainfo"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
    output = shell_output("#{bin}/lisainfo -h 2>&1")
    assert_match "Usage:", output
  end
end
