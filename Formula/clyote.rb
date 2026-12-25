# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.4.0.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.0/clyote-0.4.0-darwin-arm64.tar.gz"
      sha256 "221ab4282342a9f0e8391e14d9a9e195c7cf4522827bf33fa812af2bc3cd198d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.0/clyote-0.4.0-linux-arm64.tar.gz"
      sha256 "182f1458b242a3d570f7a340550f0ca628e4d39b410936029e05e150e40b7b2b"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.4.0/clyote-0.4.0-linux-amd64.tar.gz"
      sha256 "4d3c034465ebdffdb61fd9ef6fefb6ff4f18ef2914a5405891b4f8c2e805799a"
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
