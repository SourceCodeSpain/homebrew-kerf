# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.0/kerf-darwin-arm64.tar.gz"
      sha256 "59faf93634afee7df590871b50fa4b070beaa74eaad747dfcb6d6c270e693ff9"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.0/kerf-darwin-x64.tar.gz"
      sha256 "73fed46f4b3f207bcee96a147dfe4019ab2aa31b10b7c55f4a550d5d4f7d0477"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.0/kerf-linux-arm64.tar.gz"
      sha256 "b529d7002d0edbf0672bd5252523b6be0eae09436a94cd7c2439071c7d37841f"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.0/kerf-linux-x64.tar.gz"
      sha256 "847a0426a9ddfc1f607c178588060244a410907952414e8587f5d4a7cd65e048"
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
