class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.0/pdfblood-macos-arm64.tar.gz"
      sha256 "374d0c0404a064a14445c00e7a66317d415d8f7f152ade7d04b87de999c04f4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.0/pdfblood-linux-arm64.tar.gz"
      sha256 "9310ceab5da84e4e848adbc2b5e8c792052712aeaf94c388b33b3b30456080e0"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.0/pdfblood-linux-x64.tar.gz"
      sha256 "b9fd3d14ecc8c156804e1aee2f6dc0d378f01335dbaa17ba8f8e525f0d8e4e1b"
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
