class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.5.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.1/pdfblood-macos-arm64.tar.gz"
      sha256 "0ad850136449b6e6938fc8567418c6962969c17ce28b1594d80d80dd5cd85245"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.1/pdfblood-linux-arm64.tar.gz"
      sha256 "1aabca8dfb28e6c3989f761ac8ccccfffb06bad354fb1de8632f426ff42cfc25"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.5.1/pdfblood-linux-x64.tar.gz"
      sha256 "996b80ecf9b485c026f9742ae42ec22b0d3a0f8dc35f3d4ec10ec0cc5135eb85"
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
