# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.7.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.7/clyote-0.1.7-darwin-arm64.tar.gz"
      sha256 "52fde4fca8c07ce720720a76547d6f0cbcca35997a93ae494a3cb48e162b91f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.7/clyote-0.1.7-linux-arm64.tar.gz"
      sha256 "82d9683f295f426e77f5d889b4a50526cd8257e8a5567cff06e7e931f929c6bc"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.7/clyote-0.1.7-linux-amd64.tar.gz"
      sha256 "7b85b79ff8e36003b0fd792ccde7ebf953745ed3294f393a1838b23485e7279a"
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
