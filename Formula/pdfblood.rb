class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.5.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.2/pdfblood-macos-arm64.tar.gz"
      sha256 "c81ce2c313e5fddc06b4c3fd28869aa187c3ec7e1c8504bfd7986457394ab064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.2/pdfblood-linux-arm64.tar.gz"
      sha256 "aa4898e06d905bca598c438941cd68ec35851927e286c7ed8343d768cac66d2c"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.2/pdfblood-linux-x64.tar.gz"
      sha256 "294c716b9021299c37d01ef41e273489d95cea0d51a98a4ee4b00938e71b7ca4"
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
