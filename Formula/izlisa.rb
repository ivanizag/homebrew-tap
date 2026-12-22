class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.4.0/izlisa-macos-universal.tar.gz"
  sha256 "a6f5b473edc09d6ebee7bed28d509433a9ee72e0c5d74cdd8935cc6211df9278"
  license "MIT"

  def install
    bin.install "izlisa"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
  end
end
