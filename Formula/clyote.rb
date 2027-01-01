# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.9.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.9/clyote-0.1.9-darwin-arm64.tar.gz"
      sha256 "914dfa09cc25cd742461896cbcec0e1dde26843a73454f1f09b50fe5aaea2427"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.9/clyote-0.1.9-linux-arm64.tar.gz"
      sha256 "dc1d8c0a7d9eb6472362aac3e4f77872edb627caee434388a218f907d3060f83"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.9/clyote-0.1.9-linux-amd64.tar.gz"
      sha256 "a40a459670b6a3a1e8ede8dec0386d4235b8f73949378fc1560e2a1f02280371"
    end
  end

  def install
    bin.install "clyote"
    prefix.install "NOTICE", "THIRD_PARTY_NOTICES"
    generate_completions_from_executable(bin/"clyote", "completions")
  end

  test do
    assert_match "clyote #{version}", shell_output("#{bin}/clyote --version")
    assert_match "gcs", shell_output("#{bin}/clyote list destinations")
  end
end
