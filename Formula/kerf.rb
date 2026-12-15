# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.15.0/kerf-darwin-arm64.tar.gz"
      sha256 "946f5808ede082db4b1087b487601e510f2d966fe8a0d1767acdd667acbffead"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.15.0/kerf-darwin-x64.tar.gz"
      sha256 "c0f2ec9c6d8975dec227f289b9bbf34e452db279e29175cb64cae6106ca1818d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.15.0/kerf-linux-arm64.tar.gz"
      sha256 "240867170a8e1b7c6a38ba64dc61377392f30aea0bc6b95215b12802b6163abd"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.15.0/kerf-linux-x64.tar.gz"
      sha256 "85c1720f25ca19ada4a09f55c7e7156c30c2256951e7a0146568ba80811c1395"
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
