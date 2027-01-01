class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.8.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.0/pdfblood-macos-arm64.tar.gz"
      sha256 "a231db8b9347cc7aeb3915091601df16e58511583b74cb3331e351a0102f99db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.0/pdfblood-linux-arm64.tar.gz"
      sha256 "c809a3bb4380c03b88fdc5c54442c75e90db2968adae03ffcaa4a800f1a0eb18"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.0/pdfblood-linux-x64.tar.gz"
      sha256 "3f9d43d6d73b732687b442bf4e17a9396991af19cd90be7f9e9a0bf7b01952fb"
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
