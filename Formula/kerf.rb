# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.8.0/kerf-darwin-arm64.tar.gz"
      sha256 "5e08d272cf62792a4107593b3272707105a14ea70ae261b43311d7d0c951dd12"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.8.0/kerf-darwin-x64.tar.gz"
      sha256 "1ffbaaee8aa34de8eeeb0183d8c29caf8347fb7adbf968cbc3aab878c5a9127b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.8.0/kerf-linux-arm64.tar.gz"
      sha256 "61dd319407e570d9fb515f367630d49e18d1d6c8fad6e2d3cfdb40e2ac7a5165"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.8.0/kerf-linux-x64.tar.gz"
      sha256 "55c52f317ff24c15b48cc6d05705e9d37facb735648ae31cb779f86cefa18351"
    end
  end

  def install
    bin.install "kerf"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kerf --version").strip
    system bin/"kerf", "init"
    system bin/"kerf", "build"
    assert_path_exists testpath/"dist/kerf.css"
  end
end
