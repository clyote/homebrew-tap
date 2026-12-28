# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.4.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.4/clyote-0.1.4-darwin-arm64.tar.gz"
      sha256 "1429b9562de5721fca8b17faf74bb3e9e935d7407e7c9a2e6de4dcf560db4f55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.4/clyote-0.1.4-linux-arm64.tar.gz"
      sha256 "cbf30fa3974ec95f87946d661289aa8c9fa104b85cc047d4f6e63271c35c0877"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.4/clyote-0.1.4-linux-amd64.tar.gz"
      sha256 "a0d8a3ef401603fdfd3f6a2e51352466250219d1942acfe30dbd1cc4978eeaad"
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
