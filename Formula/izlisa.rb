class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "https://github.com/ivanizag/izlisa/releases/download/v0.3.0/izlisa-macos-universal.tar.gz"
  sha256 "5ca4b0057ddb7002c86c2ea25ed969eec1fefe3406a91befb0d264b088f7e7e8"
  license "MIT"

  def install
    bin.install "izlisa"
  end

  test do
    output = shell_output("#{bin}/izlisa -h 2>&1")
    assert_match "Usage of", output
  end
end
