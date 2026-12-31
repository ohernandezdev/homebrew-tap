class Pdfblood < Formula
  desc "Read, edit and make PDFs: text, tables, Markdown, forms, HTML to PDF"
  homepage "https://pdfblood.com"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.0/pdfblood-macos-arm64.tar.gz"
      sha256 "74b88317434407d1c23b320fe1d17bca061233cfa73d606754f81f2af51ad961"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.0/pdfblood-linux-arm64.tar.gz"
      sha256 "1f301efc06cce6bc88bd9e5fed63cf4ad5859d465f57fd7752c4e4c023d6b328"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.7.0/pdfblood-linux-x64.tar.gz"
      sha256 "8dbe6e6a4e141bbe30a3634f096891e8e6662773bbc7fa3bac63b4c7c3203d6d"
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
