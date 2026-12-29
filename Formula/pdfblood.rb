class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.4.0/pdfblood-macos-arm64.tar.gz"
      sha256 "8ae470916ff61f482c82956178c6f2a800e216e46b2afa8631487674a5cfa550"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.4.0/pdfblood-linux-arm64.tar.gz"
      sha256 "4aa6c17d52be69359562b26fd6316e52a7febb28c125c6c1f5a548c3dbd524a4"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.4.0/pdfblood-linux-x64.tar.gz"
      sha256 "61c328bcd4ada5cf8d97ed1ce58feedabc41639488ab7f2c9d638db9656d7f14"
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
