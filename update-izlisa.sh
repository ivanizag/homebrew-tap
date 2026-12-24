#!/bin/bash
# Rewrites Formula/izlisa.rb for a published release.
# Usage: ./update-izlisa.sh 1.0.0
set -e
cd "$(dirname "$0")"

version=$1
if [ -z "$version" ]; then
    echo "Usage: $0 <version>"
    exit 1
fi
base="https://github.com/ivanizag/izlisa/releases/download/v$version"

sha() {
    local tmp
    tmp=$(mktemp)
    if ! curl -sfL "$base/izlisa-macos-universal.tar.gz" -o "$tmp"; then
        rm -f "$tmp"
        echo "Cannot download izlisa-macos-universal.tar.gz from $base" >&2
        exit 1
    fi
    shasum -a 256 "$tmp" | cut -d' ' -f1
    rm -f "$tmp"
}

sha=$(sha)

cat > Formula/izlisa.rb <<EOF
class Izlisa < Formula
  desc "Apple Lisa 2 emulator"
  homepage "https://github.com/ivanizag/izlisa"
  url "$base/izlisa-macos-universal.tar.gz"
  sha256 "$sha"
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
EOF

echo "Formula/izlisa.rb updated to $version"
