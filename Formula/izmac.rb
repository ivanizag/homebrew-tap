class Izmac < Formula
  desc "Macintosh Plus emulator"
  homepage "https://github.com/ivanizag/izmac"
  url "https://github.com/ivanizag/izmac/releases/download/v1.4.2/izmac-macos-universal.tar.gz"
  sha256 "45b9d8b96006d13e14dce87b0b9a84d697c9a36df2bfbe93374ebf88775f96ee"
  license "MIT"

  def install
    bin.install "izmac"
  end

  test do
    output = shell_output("#{bin}/izmac -h 2>&1")
    assert_match "Usage of", output
  end
end
