class CatExperiments < Formula
  desc "Run AI/ML experiments with multi-language SDK support"
  homepage "https://github.com/thisisartium/cat-experiments"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.1/cat-experiments-0.1.1-darwin-arm64.tar.gz"
      sha256 "1227c1f285f53d756b902829239129c21409ca6e284838be16781f80ad236519"
    end
    on_intel do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.1/cat-experiments-0.1.1-darwin-amd64.tar.gz"
      sha256 "67068a58bc1963dda79614eee1072101efa1e79e657a4187f9d282cb9c2f2377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.1/cat-experiments-0.1.1-linux-arm64.tar.gz"
      sha256 "2ca4d10c895755058ae205db7b30f54eecf8133694096723ef00b13dee3b663e"
    end
    on_intel do
      url "https://github.com/thisisartium/cat-experiments/releases/download/cli-v0.1.1/cat-experiments-0.1.1-linux-amd64.tar.gz"
      sha256 "0ee746749cab3b2bdc3e2382b26e08a9ccec56b688115d0cb2bdddb72ce9f1c6"
    end
  end

  def install
    bin.install "cat-experiments"
  end

  test do
    assert_match "cat-experiments", shell_output("#{bin}/cat-experiments --help 2>&1", 0)
  end
end
