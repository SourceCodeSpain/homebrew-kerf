# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.13.0/kerf-darwin-arm64.tar.gz"
      sha256 "d4c8cd2aa3db53dc7146448af09db323c6a2baeab0f902e1ee3ebe2f27965e33"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.13.0/kerf-darwin-x64.tar.gz"
      sha256 "43185ddb241dcf1384547d0d1c2d90d6e63c00f1bf1d4d126bc72d38e988bda3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.13.0/kerf-linux-arm64.tar.gz"
      sha256 "b06861d8282f42861804e1dffc6e585864b52494f596e17a90927eb20773e477"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.13.0/kerf-linux-x64.tar.gz"
      sha256 "8a9fbc753bb6c02e860acd4b991ba6c0d23eb73334cd79e9fa78e1fe2b073e3e"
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
