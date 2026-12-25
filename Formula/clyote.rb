# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.4.2.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.2/clyote-0.4.2-darwin-arm64.tar.gz"
      sha256 "6b42f21f436c4e4f9482c0dfe1a3d8dc0586d278fc9121872c7273c3302145ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.2/clyote-0.4.2-linux-arm64.tar.gz"
      sha256 "4b988d5b8713087de0b2e1b089bc98e9235ac94884998faa465f06846893b86b"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.4.2/clyote-0.4.2-linux-amd64.tar.gz"
      sha256 "c071567e01043d4177b6de9a3ff4781690127e6261bb1b1df9bb37e48ce4e11f"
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
