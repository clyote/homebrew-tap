# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.3.0.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/clyote/clyote/releases/download/v0.3.0/clyote-0.3.0-darwin-arm64.tar.gz"
    sha256 "ddc9f1994d4ed6c2faf50e64010214f74aa7b8f79397c826561d79bde5e589ea"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.3.0/clyote-0.3.0-linux-arm64.tar.gz"
      sha256 "8e08d4ac27eb2e6c4d13ad48c4ffec59a9959ae3b56639451c3c4ff69564d2a4"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.3.0/clyote-0.3.0-linux-amd64.tar.gz"
      sha256 "f7dc1aa432e67691300ccd845ad517c89b2c04581410aae31d68341ae3c9efba"
    end
  end

  def install
    bin.install "clyote"
    prefix.install "NOTICE", "THIRD_PARTY_NOTICES"
    generate_completions_from_executable(bin/"clyote", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "clyote #{version}", shell_output("#{bin}/clyote --version")
    assert_match "gcs", shell_output("#{bin}/clyote list destinations")
  end
end
