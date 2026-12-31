class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.6.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.2/pdfblood-macos-arm64.tar.gz"
      sha256 "3eb0b362453572eb0c181ab639cccb8354caae9977f699fcd0e46187988951c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.2/pdfblood-linux-arm64.tar.gz"
      sha256 "ecd0a40bdbaa2e255c5e8d7e937f09bbef38cbc6b4c673abdd8cf45110d4aadb"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.2/pdfblood-linux-x64.tar.gz"
      sha256 "a8693a724f5a8b38b901a6f39acae715af9b91e042e4143ef3fdbf596887a2b9"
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
