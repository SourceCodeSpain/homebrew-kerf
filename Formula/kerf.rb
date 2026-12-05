# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.9.0/kerf-darwin-arm64.tar.gz"
      sha256 "93f21c93b9464b1c2dced53c10cf55928f426095aa401f59f5b7aef0da8c172e"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.9.0/kerf-darwin-x64.tar.gz"
      sha256 "ff48f11910f233256a8d526c4a8ac7481e6cfdc9c05e1b6862efa18335a0cdaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.9.0/kerf-linux-arm64.tar.gz"
      sha256 "e6cac5c6f6e396356c0012f5d458be5ed828f9642aefa5118c9d6a3fed1cc434"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.9.0/kerf-linux-x64.tar.gz"
      sha256 "3fb4fb1a1f2e10d4702fef63c9d77c92d27e35934d6c0b81b0c30691b3460f85"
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
