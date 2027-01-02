class Pdfblood < Formula
  desc "Read, edit and redact PDFs: tables, Markdown, HTML to PDF without a browser"
  homepage "https://pdfblood.com"
  version "0.8.2"
  license "MIT"

  # The same program, packed as Homebrew packs its own, for macOS 15 and later. Without it Homebrew takes this
  # formula for something to build, and asks for the newest Command Line Tools first.
  bottle do
    root_url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4090ac1042b234c29a813f850e93ba8f6ddb1b24ba5f87ae0da8585db42b85f4"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.2/pdfblood-macos-arm64.tar.gz"
      sha256 "3de1f8af83358e1a647ec79b6fabeee9728e5029820339c3b712a1af4821a55b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.2/pdfblood-linux-arm64.tar.gz"
      sha256 "58cee0c91cdb1ce80937f1ac2ee2191fe0554a11e52d9e8a011b423208b3ffac"
    end
    on_intel do
      url "https://github.com/ohernandezdev/pdfblood/releases/download/v0.8.2/pdfblood-linux-x64.tar.gz"
      sha256 "e01880ffafe27244b433c3115f662f2baef024e2ae51ea75780794f5fa94a5c1"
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
