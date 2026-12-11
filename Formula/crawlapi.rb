class Crawlapi < Formula
  desc "Web scraping CLI & MCP server for AI agents (markdown, JSON, PDFs, schema)"
  homepage "https://crawlapi.dev"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.3/crawl-aarch64-apple-darwin.tar.gz"
      sha256 "b6e51bd0aea090dbdc79ff07be46d98bf60d060b955229b9a644ed9cc6efd25a"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.3/crawl-x86_64-apple-darwin.tar.gz"
      sha256 "18d1c3f23d67d609ed1271ad584950cdc9f0104db9cc3a35af769d03bd4f7161"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.3/crawl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4962030819e01b8fb1da418a787120c7b326586e786d57203db23ccdebc7a41"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.3/crawl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff0b3199ecd41d214cccd0ad5474eacc7b79df98102048e866e17c2ca47d9f54"
    end
  end

  def install
    bin.install "crawl"
    bin.install_symlink "crawl" => "crawlapi"
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crawl --version")
  end
end
