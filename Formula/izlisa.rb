class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.4.0/izlisa-macos-universal.tar.gz"
  sha256 "1dd0137215b59a564b4c5d62fc87dd4556343324548453fa3961a089cdb6f082"
  license "MIT"

  def install
    bin.install "izlisa"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
  end
end
