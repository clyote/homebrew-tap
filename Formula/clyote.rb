# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.8.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.8/clyote-0.1.8-darwin-arm64.tar.gz"
      sha256 "59a109502566205c53e16096a66ffb78e6b69f40816cab383db76cb5edb5b583"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.8/clyote-0.1.8-linux-arm64.tar.gz"
      sha256 "487c41ae58e958727adfeb6de66230f0221fbb45986f0fc66f1ced4944e42a38"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.8/clyote-0.1.8-linux-amd64.tar.gz"
      sha256 "de94887473ed9d21ac92cc63c7bec2d1c95360fceea4d212b0f0e992dbe49363"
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
