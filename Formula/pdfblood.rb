class Pdfblood < Formula
  desc "Read, edit and redact PDFs: tables, Markdown, HTML to PDF without a browser"
  homepage "https://pdfblood.com"
  version "0.8.1"
  license "MIT"

  # The same program, packed as Homebrew packs its own, for macOS 15 and later. Without it Homebrew takes this
  # formula for something to build, and asks for the newest Command Line Tools first.
  bottle do
    root_url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cd5aaaf8604d79c6f7233b6e344e8d604898870644dc65e9a02bab2dd4a92cfc"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.1/pdfblood-macos-arm64.tar.gz"
      sha256 "a9a4021337a6ca07394298d06fd9bc3b4de1a41f26055919eb43957ae580abe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.1/pdfblood-linux-arm64.tar.gz"
      sha256 "3599a8220c98e4bd8ea4fbc1ed9468ea2eef04f53c568e1dfc6c4d76ce07b887"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.1/pdfblood-linux-x64.tar.gz"
      sha256 "75233082b28d0297c03719314446b95be41b2776461ac197a7559c6eb4c5cd03"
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
