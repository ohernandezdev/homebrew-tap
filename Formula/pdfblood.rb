class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.1/pdfblood-macos-arm64.tar.gz"
      sha256 "474710a9417cec7630dac06c287623ce4d2c2583cb5eb0fa1855748e57142eb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.1/pdfblood-linux-arm64.tar.gz"
      sha256 "52da79bd32f374de0442ddb98bd9ea8793cdb5647d5a97e4e7e9341a4d4ef6c5"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.1/pdfblood-linux-x64.tar.gz"
      sha256 "f97f33b7fe4ce9ec70aa590e7eb1bb0dd2ba3371ea0615fcdb9a0a71ef8ea0bf"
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
