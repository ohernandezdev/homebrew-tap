class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.5.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.3/pdfblood-macos-arm64.tar.gz"
      sha256 "a990810244e725624e0db49f41f0da2eedb6eda29b0654fb1e72042c71f8415a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.3/pdfblood-linux-arm64.tar.gz"
      sha256 "bf7867c923680328e838c5c16ff9c47c1d4667975911774469a0a23dc9a1e530"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.3/pdfblood-linux-x64.tar.gz"
      sha256 "ec985256cdd35f8305644cb8c0aeff33e9203fe15615f2e06d8b396a5c7a9e55"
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
