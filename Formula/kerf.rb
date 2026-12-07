# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.11.0/kerf-darwin-arm64.tar.gz"
      sha256 "4ee55abd2a9e393ddd43854aa9f309d990e5bcb36c1c15ff7e4416d5027a0bb6"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.11.0/kerf-darwin-x64.tar.gz"
      sha256 "661e443cc57bf3c6e16829721d778825c21b438a17ad704c736e353067841c7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.11.0/kerf-linux-arm64.tar.gz"
      sha256 "62cc39e6a52814413634e967f02a0b9345d6696e2d899a46c93c7daeb7cffb21"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.11.0/kerf-linux-x64.tar.gz"
      sha256 "34255b2d5d858c4d1180d60f6dc4f1e8b6d63e3ad9874029ea7e9d00ba51ee11"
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
