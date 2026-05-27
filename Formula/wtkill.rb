class Wtkill < Formula
  desc "Find and clean stale git worktrees across all your repos — TUI + JSON CLI"
  homepage "https://github.com/ohernandezdev/wtkill"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ohernandezdev/wtkill/releases/download/v#{version}/wtkill-v#{version}-darwin-arm64.tar.gz"
      sha256 "9d3e9ae2a0463d1bf0da1a3edea6d24ff7f81c70ec56f68611a61789c1775ab5"
    else
      odie "wtkill: prebuilt Intel macOS binary is not published — build from source: https://github.com/ohernandezdev/wtkill"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/wtkill/releases/download/v#{version}/wtkill-v#{version}-linux-arm64.tar.gz"
      sha256 "a16408622fe278fc50613b96cbd87c9e321bc00e09dd36b78028ced2c9772989"
    end
    on_intel do
      url "https://github.com/ohernandezdev/wtkill/releases/download/v#{version}/wtkill-v#{version}-linux-amd64.tar.gz"
      sha256 "fb6407c8ff9be8f844a2c18e1ec11efb7b43387441156874ab2978e297e78c03"
    end
  end

  def install
    bin.install "wtkill"
  end

  test do
    assert_match "wtkill #{version}", shell_output("#{bin}/wtkill --version")
    # smoke test: clean without filters must refuse (exit 2)
    output = shell_output("#{bin}/wtkill clean 2>&1", 2)
    assert_match "at least one filter required", output
  end
end
