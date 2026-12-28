class Pdfblood < Formula
  desc "Read PDFs: Markdown with tables, text, words and tables"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.0/pdfblood-macos-arm64.tar.gz"
      sha256 "84df6f09d1ae41c493d2995e5d4e527850cdfdca939e00d8dcc0955c5907550a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.0/pdfblood-linux-arm64.tar.gz"
      sha256 "93c5f9d2a7392b42005cc88df027fe3ffb01b283942fea7d7b46820cd1a8946d"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.0/pdfblood-linux-x64.tar.gz"
      sha256 "0a8c0ff184cc9ec0c031ec0e707d9e659663135e55cb414edafc21efaa9c9979"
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
