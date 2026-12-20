# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.1/kerf-darwin-arm64.tar.gz"
      sha256 "ec0f802b33810522e8f290f2920f2baab0aa5414bb8d4ca7f7fc1be7049e94dc"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.1/kerf-darwin-x64.tar.gz"
      sha256 "e4eec2df7af5ac40d69da551df10fcea873b1bfc035847dfc55acce1cf97247c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.1/kerf-linux-arm64.tar.gz"
      sha256 "510aecb4af8f3c28e1676112e069cb24feafdcd670d349bede6da9a5e6f63163"
    end
    on_intel do
      url "https://github.com/SourceCodeSpain/kerf/releases/download/v0.17.1/kerf-linux-x64.tar.gz"
      sha256 "3f4c08cc8605b01c421ccbfb0c55e2ae49bed8ad8863dd617b6e3212fc45db94"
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
