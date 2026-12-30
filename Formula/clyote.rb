# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.6.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.6/clyote-0.1.6-darwin-arm64.tar.gz"
      sha256 "18428b4eae5bcaf91e85aed2e3b921cbf9843bbafa7f78367d4b849e1e9b6013"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.6/clyote-0.1.6-linux-arm64.tar.gz"
      sha256 "771c61b7ce40148fc8a567dd1833a8055a25b4206554a08bb845df51eb14493b"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.6/clyote-0.1.6-linux-amd64.tar.gz"
      sha256 "40bda3026b9535b36eea12fdbca778704352e2a8d2780353f751187da6a0cd27"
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
