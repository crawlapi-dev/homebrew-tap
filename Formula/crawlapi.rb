class Crawlapi < Formula
  desc "Web scraping CLI & MCP server for AI agents (markdown, JSON, PDFs, schema)"
  homepage "https://crawlapi.dev"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.2/crawl-aarch64-apple-darwin.tar.gz"
      sha256 "900435d8cdcaca5a2b6ec6a02c038548efe308938324b6a4a245361c27570614"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.2/crawl-x86_64-apple-darwin.tar.gz"
      sha256 "6f7f05a921c98937766ef0edece8ef34d937846b7b2c148082e271d85c22b766"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.2/crawl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20a9cb872bcaae4dd2deae9f3e04140731544e58635ee09232e2fb5c283c95be"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.2/crawl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed561e042eadd7d9e1ae903fc2c8e82ba552eb669fc2d7854f84c5cd383f9e67"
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
