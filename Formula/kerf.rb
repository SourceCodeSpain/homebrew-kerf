# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.10.0/kerf-darwin-arm64.tar.gz"
      sha256 "4e4da3a7ffcbdf8b7792d8677a6b141958648e49c7ce43ca73fa5b15b0d74862"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.10.0/kerf-darwin-x64.tar.gz"
      sha256 "71f962e429b595a0546ddbbff1e56db3d1e275711de96b0446bafbefb76263bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.10.0/kerf-linux-arm64.tar.gz"
      sha256 "61ed932c8ca5711d7c8c03a13bc74a69889aadcebaf7ba0874c2073cb665ab8c"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.10.0/kerf-linux-x64.tar.gz"
      sha256 "2b9826e4eece4c35ba40fceacade6abcbdecddf38ca1e1dcf6ecd21dc88a2b32"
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
