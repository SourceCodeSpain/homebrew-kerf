# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.7.1/kerf-darwin-arm64.tar.gz"
      sha256 "0e61abc0f83eab2c69c6838044517d1d3ab3b05919282338d9bdb0f7b317f9dd"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.7.1/kerf-darwin-x64.tar.gz"
      sha256 "07b1117091b5eafe616b525325a1df2c0652d0a8ac42dc33fb1e8d082f4fa1d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.7.1/kerf-linux-arm64.tar.gz"
      sha256 "14607cda352a345faeb2d7e861ffd4f07c1a2d6e59a215292dba903badaebe93"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.7.1/kerf-linux-x64.tar.gz"
      sha256 "c63bc1a76d50a516f266da590eb683f1d8ecb6ea041e134eb1fd85382ee28f67"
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
