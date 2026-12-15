class Retina < Formula
  desc "FFmpeg-compatible video CLI built for AI agents"
  homepage "https://ohernandezdev.github.io/retina/"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-aarch64-apple-darwin.tar.gz"
      sha256 "1245290ea2b9194e51b6c87e3b5ff635f9b413a1d61233aaeaf21580b6465ee5"
    else
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-apple-darwin.tar.gz"
      sha256 "6354505ffb17bee6fdbaf1964fe550935578b9095c3faf475b242ab7f28d98d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ohernandezdev/retina/releases/download/v#{version}/retina-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe4cbb73dc5562bdbd94fa39f0ea7776a355669ca8c321c518f15b178911581e"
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
