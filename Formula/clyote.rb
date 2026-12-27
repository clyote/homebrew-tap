# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.3.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.3/clyote-0.1.3-darwin-arm64.tar.gz"
      sha256 "e5a2e2967adadd86340eaa119261665a5ef13bbebac720daf749f51b6fb06350"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.3/clyote-0.1.3-linux-arm64.tar.gz"
      sha256 "4512cf25b58841e52f2c41807ce81c992c65de92b25f8e87361b16234771da19"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.3/clyote-0.1.3-linux-amd64.tar.gz"
      sha256 "14c61dbc8dd08ab6d4622a8dbff9e49e22c3828d055c47cc533c272cc31f1c6d"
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
