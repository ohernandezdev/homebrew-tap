class Pdfblood < Formula
  desc "Read PDFs: Markdown with tables, text, words and tables"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.2.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.2/pdfblood-macos-arm64.tar.gz"
      sha256 "210b07aeaa147c5262c6ed5247c214b2055094a7ee6782e64b7d9aec66ee5f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.2/pdfblood-linux-arm64.tar.gz"
      sha256 "0dea7f9053542db9bb384373a73d90dbb91fc254f3d871997bd427ca8e888be0"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.2/pdfblood-linux-x64.tar.gz"
      sha256 "4716142e0f3e79535948fba7954f30a913c88b48e863177ba6dd14564ab64251"
    end
  end

  def install
    bin.install "pdfblood"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdfblood --version")
    assert_match "invalid_pdf", pipe_output("#{bin}/pdfblood text --jsonl - 2>/dev/null", "no PDF", 4)
  end
end
