class Crawlapi < Formula
  desc "Turn any web page into clean markdown or structured JSON"
  homepage "https://crawlapi.dev"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.1/crawl-aarch64-apple-darwin.tar.gz"
      sha256 "8b0b4d97df07b8f07b90427956b8501338190a9201f8358d564441f8e3a77fbc"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.1/crawl-x86_64-apple-darwin.tar.gz"
      sha256 "f2024095bc575bd4a3f6dd7ea12570a03905f927d794c706d3a25cb2683fb22a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.1/crawl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a178036a826440e90ccd6e91672aa515b0f296de77f9357260e424d22a2cb97"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.1/crawl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "601748dfa9634504016da5cae4f7eda238009dfa17cb4e64e3569f0d2e742957"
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
