# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.0.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.0/clyote-0.1.0-darwin-arm64.tar.gz"
      sha256 "81bd52b7534aabdde081ba0194715317bc49e0ce1c0749a859359527d94f5fd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.0/clyote-0.1.0-linux-arm64.tar.gz"
      sha256 "190f97741bd58fcea4e52768aa84fbc0fe9715d580528726c362cfc6ad8ea2b1"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.0/clyote-0.1.0-linux-amd64.tar.gz"
      sha256 "34267bf7749ebf789537e696f7fa2d14a88cf56870e465911eee0e30f8e7988a"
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
