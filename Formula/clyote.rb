# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.3.2.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.2/clyote-0.3.2-darwin-arm64.tar.gz"
      sha256 "57329ce7efc2e683151016b6b9c4dd922ae6a93ee2e22243c287a13c0a3fb331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.2/clyote-0.3.2-linux-arm64.tar.gz"
      sha256 "dd3b700bd78efc2df4f36fc7aefcbadcf6ac626985dc23553f437c44168d6852"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.3.2/clyote-0.3.2-linux-amd64.tar.gz"
      sha256 "6cb39dd91395292b0d6c7d2da81e6838b03ef26baaa959d5986a0c152326bc89"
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
