class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.6.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.1/pdfblood-macos-arm64.tar.gz"
      sha256 "fa458bb2afc2ca9c8ec4b58c1ebe1e80169df0b420b3a983128f1af4bf6775a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.1/pdfblood-linux-arm64.tar.gz"
      sha256 "ea1022bddc765ae1933e831553d9ace955452877aa0a516821dcf168b2dea0e5"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.6.1/pdfblood-linux-x64.tar.gz"
      sha256 "64bbb50007f8e00a86797e1b7ed8beb80a0c49f5ae46c5310a29e1ecb512ee28"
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
