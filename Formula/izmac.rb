class Izmac < Formula
  desc "Macintosh Plus emulator"
  homepage "https://github.com/ivanizag/izmac"
  url "https://github.com/ivanizag/izmac/releases/download/v1.6.0/izmac-macos-universal.tar.gz"
  sha256 "c3cd402abdc054fd0792ccbf1d0104dc719a4a6b07f63c4a24c51f22a5ccc4cf"
  license "MIT"

  def install
    bin.install "izmac"
  end

  test do
    output = shell_output("#{bin}/izmac -h 2>&1")
    assert_match "Usage of", output
  end
end
