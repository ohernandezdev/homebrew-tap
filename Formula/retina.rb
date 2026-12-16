class Retina < Formula
  desc "FFmpeg-compatible video CLI built for AI agents"
  homepage "https://ohernandezdev.github.io/retina/"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-aarch64-apple-darwin.tar.gz"
      sha256 "3af0a21b932ea39ead1ee1385cd31e9bb7ddf758903b6d281dbb821d4ba74353"
    else
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-apple-darwin.tar.gz"
      sha256 "a2a560af3f27c353a0b5ac706b838c9b2036fe892c832e6005f20cb33653bcea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95b5a4cd91ca2f41c8c35f1d20b8a5be2559dee265504e39eefe033d069bcfed"
    end
    on_arm do
      odie "retina: no prebuilt Linux arm64 binary yet; build from source: https://github.com/ohernandezdev/retina"
    end
  end

  def install
    bin.install "retina"
    pkgshare.install "SKILL.md"
  end

  def caveats
    <<~EOS
      The agent skill is in #{opt_pkgshare}/SKILL.md.
      Copy it to your agent's skills folder, for example:
        mkdir -p ~/.claude/skills/retina && cp #{opt_pkgshare}/SKILL.md ~/.claude/skills/retina/
    EOS
  end

  test do
    assert_match "retina-#{version}", shell_output("#{bin}/retina -version")
  end
end
