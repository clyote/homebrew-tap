# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.1.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.1/clyote-0.1.1-darwin-arm64.tar.gz"
      sha256 "b957ce12a09ea2255f99f7d4caf8c0d8d543082826375bb7940928822fbf3046"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.1/clyote-0.1.1-linux-arm64.tar.gz"
      sha256 "f2731879769dde391c818cedeb432204beafec6a027fd5759f9ed569074bc84f"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.1/clyote-0.1.1-linux-amd64.tar.gz"
      sha256 "66994d11777c12eb8bc1a5b38d849b2ba2f2dd58c51dc6ed06343036f77e8923"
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
