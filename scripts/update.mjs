// Writes Formula/kerf.rb for Kerf's latest release (or the version given),
// from the release's SHA256SUMS. Run by .github/workflows/update.yml.
//
//   node scripts/update.mjs [0.7.1]
import { writeFileSync } from "node:fs";

const repo = "SourceCodeSpain/kerf";
const headers = process.env.GITHUB_TOKEN ? { authorization: `Bearer ${process.env.GITHUB_TOKEN}` } : {};
const get = async (url) => {
  const r = await fetch(url, { headers });
  if (!r.ok) throw new Error(`${url}: ${r.status}`);
  return r;
};

const version = process.argv[2] ?? (await (await get(`https://api.github.com/repos/${repo}/releases/latest`)).json()).tag_name.replace(/^v/, "");
const base = `https://github.com/${repo}/releases/download/v${version}`;
const sums = Object.fromEntries(
  (await (await get(`${base}/SHA256SUMS`)).text())
    .trim()
    .split("\n")
    .map((line) => line.split(/\s+/).reverse()),
);
const asset = (target) => {
  const name = `kerf-${target}.tar.gz`;
  if (!sums[name]) throw new Error(`no ${name} in v${version}`);
  return `url "${base}/${name}"\n      sha256 "${sums[name]}"`;
};

writeFileSync(
  "Formula/kerf.rb",
  `# Written by scripts/update.mjs from Kerf's release: don't edit by hand.
class Kerf < Formula
  desc "CSS framework that checks your design system and accessibility as you build"
  homepage "https://kerfcss.dev"
  version "${version}"
  license "MIT"

  on_macos do
    on_arm do
      ${asset("darwin-arm64")}
    end
    on_intel do
      ${asset("darwin-x64")}
    end
  end

  on_linux do
    on_arm do
      ${asset("linux-arm64")}
    end
    on_intel do
      ${asset("linux-x64")}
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
`,
);
console.log(`Formula/kerf.rb: ${version}`);
