# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.2.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.2/clyote-0.1.2-darwin-arm64.tar.gz"
      sha256 "5a8ca72eca1822cf3476cbb160f4fdc22628d97eb8d293fcad8257a1ab828c13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.2/clyote-0.1.2-linux-arm64.tar.gz"
      sha256 "431979be6a88d4a9b21f071b9ec518102093e5e189034bc857a39d9b8b5f42ad"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.2/clyote-0.1.2-linux-amd64.tar.gz"
      sha256 "a641060cabc4b8adbd592a9a70e5b1ad9c3aec2b13936c1867c5d2f248a23e69"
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
