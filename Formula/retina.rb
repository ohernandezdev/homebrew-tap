class Retina < Formula
  desc "FFmpeg-compatible video CLI built for AI agents"
  homepage "https://ohernandezdev.github.io/retina/"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-aarch64-apple-darwin.tar.gz"
      sha256 "f27b21f707bc2d26ce1e551126c1f5f0e23c9bfe496313da3decdc845c717c3a"
    else
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-apple-darwin.tar.gz"
      sha256 "4fa77f105f2ed70379255d615ab2dc24cb96406fba9808ca0c0a4e199fe0b2f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fdc4a3e8778a0d0648cd07234f413f2b829f111b5463417381cf1d19004d48e"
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
