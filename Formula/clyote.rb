# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.10.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.10/clyote-0.1.10-darwin-arm64.tar.gz"
      sha256 "6b030702173d644fa4d7b20006c96be5393bfbcf02f12251e73099982ea5eb2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.10/clyote-0.1.10-linux-arm64.tar.gz"
      sha256 "f3527ed08f5459bd8b55981d7b6d7b5a58f0cb449f34dadb614e017b6425a8c5"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.10/clyote-0.1.10-linux-amd64.tar.gz"
      sha256 "0dde56a4ba04b4cba5c6e40d6bf31c856dcca93b51070564ebb0922617ff8da0"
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
