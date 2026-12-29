class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.0/pdfblood-macos-arm64.tar.gz"
      sha256 "6c73085439a8b1466c1d28cf2c40d311d2679e40f357baf59bc353050c102953"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.0/pdfblood-linux-arm64.tar.gz"
      sha256 "8957fae1719705799dc33b32894eedfe7fee48c29aef98fef31ef6ff2f42142d"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.3.0/pdfblood-linux-x64.tar.gz"
      sha256 "d2e7ba1a3543f0a2840d2c942be9eeaf2a97dea823657c0cb08783d4d4da9ad6"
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
