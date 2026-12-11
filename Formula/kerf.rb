# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.14.0/kerf-darwin-arm64.tar.gz"
      sha256 "db662ca805e4a82c76956b3db1d9e46113fe71cb937eeb1db14432b80f6cdd7c"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.14.0/kerf-darwin-x64.tar.gz"
      sha256 "cedd4d97edb39262f33ee48f62ee481e6691410209766f6f8ca0ba74fb0158fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.14.0/kerf-linux-arm64.tar.gz"
      sha256 "26b0e3566352f2110f3b5af97907188255fe55226373fb89c8a95e7b812e0fbf"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.14.0/kerf-linux-x64.tar.gz"
      sha256 "4228a3f54b4cba7d2bda978d016a1cd389d078b369a474b4da33fc2ce89f3594"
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
