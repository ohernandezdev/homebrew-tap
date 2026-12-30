class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.0/pdfblood-macos-arm64.tar.gz"
      sha256 "08a7b924848d911da1f04f05f4993218dbaf8efe8ef176e96eb0186b321bfb7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.0/pdfblood-linux-arm64.tar.gz"
      sha256 "9c8275af81cc979771eb7ded4baca6491f27c8b2edc359e341c3f4391a323805"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.0/pdfblood-linux-x64.tar.gz"
      sha256 "a6044473198ddcd0968c0e2e91f9836d18183bec42abaaf3282eecccd69c8c25"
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
