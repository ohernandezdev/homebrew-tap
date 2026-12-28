class Pdfblood < Formula
  desc "Read PDFs: Markdown with tables, text, words and tables"
  homepage "https://github.com/ohernandezdev/pdfblood"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.1/pdfblood-macos-arm64.tar.gz"
      sha256 "a04d81c6eced12dabccd1a23b9d4bb7c8c5b7a54e804be08574383055dbf1b21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.1/pdfblood-linux-arm64.tar.gz"
      sha256 "2ac257057e2bc07e4bffb5e2aa7163ece3696563cfa0d675a97b05166c70540a"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.2.1/pdfblood-linux-x64.tar.gz"
      sha256 "5173c8744cbbcd2911f6efe565e54a3b95d79abbf50783e9b4e84c3628cba576"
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
