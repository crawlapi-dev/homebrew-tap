class Crawlapi < Formula
  desc "Turn any web page into clean markdown or structured JSON"
  homepage "https://crawlapi.dev"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.0/crawl-aarch64-apple-darwin.tar.gz"
      sha256 "dfd7ffe612adce18cbcbdc335d9f356ee875321a46e2ba5d01b3176c04b9a1de"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.0/crawl-x86_64-apple-darwin.tar.gz"
      sha256 "49ba35ad10166d38b295dbeadca97d2e4812d4248e2f2d82e883f0fb9797294b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.0/crawl-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76bb77628bd19ec2717322c6855ababc7fad726f99a991bb13709716ef4f8a31"
    end
    on_intel do
      url "https://github.com/crawlapi-dev/crawl/releases/download/v0.1.0/crawl-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67738001789371f9250c3b3b5671fcfd4f9a995eeff5c5413de1f9a0c634f6e1"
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
