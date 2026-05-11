class CatExperiments < Formula
  desc "Run AI/ML experiments with multi-language SDK support"
  homepage "https://github.com/thisisartium/cat-experiments"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.0/cat-experiments-0.1.0-darwin-arm64.tar.gz"
      sha256 "8df8f7cb7309c242e882367686c473ceb846cb6fc797af20ba6ad2c5072e2aa0"
    end
    on_intel do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.0/cat-experiments-0.1.0-darwin-amd64.tar.gz"
      sha256 "80d9480f4d75cf8374555d689c764d2563db1791097212ef79b94bd3e1306f88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.0/cat-experiments-0.1.0-linux-arm64.tar.gz"
      sha256 "6c295ac59a9bb91ae0615538fcbe4a70738f8f82a9982840e0630c0b338539c8"
    end
    on_intel do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.0/cat-experiments-0.1.0-linux-amd64.tar.gz"
      sha256 "bcc235e6b980855747c293b6baa002cc06fff36a966fd13cf6bd9485c8171b95"
    end
  end

  def install
    bin.install "cat-experiments"
  end

  test do
    assert_match "cat-experiments", shell_output("#{bin}/cat-experiments --help 2>&1", 0)
  end
end
