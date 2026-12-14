class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.2.0/izlisa-macos-universal.tar.gz"
  sha256 "4bd06e3c56cede816e7c7c6ae2a28db821356ac2f5934741f942e93add1e7a7a"
  license "MIT"

  def install
    bin.install "izlisa"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
  end
end
