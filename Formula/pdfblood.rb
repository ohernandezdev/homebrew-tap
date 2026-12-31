class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.7.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.1/pdfblood-macos-arm64.tar.gz"
      sha256 "f33496958cc936ea655306e13b054083eaebfc7a03efad55b5abcda5dd17ab88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.1/pdfblood-linux-arm64.tar.gz"
      sha256 "e1779705a07f8fe9a691426290c207a74c3741f6e93dafa614d8e27a4933abdc"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.1/pdfblood-linux-x64.tar.gz"
      sha256 "f6f937ff531811c7e3f6a184b000cbdcd5b8b3730d9f89934b1a3fe9d526e8eb"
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
