# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.12.0/kerf-darwin-arm64.tar.gz"
      sha256 "ec259299cc527c173b0f1185ceb50d1bcfeea7b7876c84b46fc01f6240581f3b"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.12.0/kerf-darwin-x64.tar.gz"
      sha256 "ad56d3d671b81f43e17ff0552e2dcff60c0af7b9a5bf9540fbdda7aa3d990c24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.12.0/kerf-linux-arm64.tar.gz"
      sha256 "569ad5510bcdaa65bf07b09c8218f0dd5bb3f6061e82c8e704ceab0010ceabe8"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.12.0/kerf-linux-x64.tar.gz"
      sha256 "a57c613f81b70a76c3641e0d9a97205dae2f1cda44cd2c39a849c06a96edce24"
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
