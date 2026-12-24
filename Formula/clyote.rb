# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.3.3.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.3/clyote-0.3.3-darwin-arm64.tar.gz"
      sha256 "416c42e51b988a9a84671058f94e8f288018cf9af97272496b3a5921e348fb72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.3/clyote-0.3.3-linux-arm64.tar.gz"
      sha256 "2b63a9393a8e52095a714269c9f0c9829fc8bf3a2c1eeef5f3ccc6a06a7bfd17"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.3.3/clyote-0.3.3-linux-amd64.tar.gz"
      sha256 "711c85213d819c5490d60a40ad6ef47c92f6ba0626f62e37045638a7055da1b1"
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
