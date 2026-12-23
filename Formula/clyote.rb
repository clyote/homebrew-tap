# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.3.1.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.1/clyote-0.3.1-darwin-arm64.tar.gz"
      sha256 "7badc0590efef245a9d5ab9d1d07f5d59ded967caf2520ad37275d526a2d8250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.1/clyote-0.3.1-linux-arm64.tar.gz"
      sha256 "af0ed55e508e3144dde27093c02de98d1c06da497a5f567d0f7a87d15f126bf7"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.3.1/clyote-0.3.1-linux-amd64.tar.gz"
      sha256 "16ba86cd7565c9f680e2a4ec41487be33b4345d602fa8df0951358674960d40b"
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
