class Izmac < Formula
  desc "Macintosh Plus emulator"
  homepage "https://github.com/ivanizag/izmac"
  url "https://github.com/ivanizag/izmac/releases/download/v1.5.0/izmac-macos-universal.tar.gz"
  sha256 "b7e8c1fb0938cd484a8f6e53370be870e2ab498eba2212ea7d566c9081a2c1e5"
  license "MIT"

  def install
    bin.install "izmac"
  end

  test do
    output = shell_output("#{bin}/izmac -h 2>&1")
    assert_match "Usage of", output
  end
end
