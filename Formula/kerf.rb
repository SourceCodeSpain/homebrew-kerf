# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.18.0/kerf-darwin-arm64.tar.gz"
      sha256 "c0a2a76f7b7f552a2a2df7e23640fb6061b055c5d1d982d62db8c24023a2fef5"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.18.0/kerf-darwin-x64.tar.gz"
      sha256 "c1fe0f14ce5cc483b6cb3ac07c3c524d82f318f599e66ac380676f1484c83843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.18.0/kerf-linux-arm64.tar.gz"
      sha256 "9068c38381ff5e4a994503d9f406c0986d311a641ac46dba9e9a540d11a292eb"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.18.0/kerf-linux-x64.tar.gz"
      sha256 "8a47c414b4104e7ae34a02c60bd848783e33c409a9a02779decce96042fbc0aa"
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
