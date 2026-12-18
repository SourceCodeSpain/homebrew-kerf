# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.16.0/kerf-darwin-arm64.tar.gz"
      sha256 "98d3d3e7ae8e02251d1225fa06d7f602593a4ad525d5071c1aef6fb7bd9712a4"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.16.0/kerf-darwin-x64.tar.gz"
      sha256 "bd597a1534a3e1751b2754b5b985386d3e1f6468ac6cf8f5cd264bccc01195fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.16.0/kerf-linux-arm64.tar.gz"
      sha256 "52e9ebcc3b60506cc5af8b9d8e3b683b9fac47aa2d9cd8049dad5ad0358a74d4"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.16.0/kerf-linux-x64.tar.gz"
      sha256 "6f94279ba38cfaceaf0b66d73faff10e7f89f15ec063b0aa8ed158f8dfc889c0"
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
