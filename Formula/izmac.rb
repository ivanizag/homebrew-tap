class Izmac < Formula
  desc "Macintosh Plus emulator"
  homepage "https://github.com/ivanizag/izmac"
  url "https://github.com/ivanizag/izmac/releases/download/v1.4.1/izmac-macos-universal.tar.gz"
  sha256 "2689c70c1a6bb010e863c7fd59066fd07dd79c7a02641012355d6cc2eff55c14"
  license "MIT"

  def install
    bin.install "izmac"
  end

  test do
    output = shell_output("#{bin}/izmac -h 2>&1")
    assert_match "Usage of", output
  end
end
