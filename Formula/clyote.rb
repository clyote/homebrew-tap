# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.1.5.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.5/clyote-0.1.5-darwin-arm64.tar.gz"
      sha256 "f010c2aa1e6f6379f30c56d3187433032f036ef0bd9a5be62fee683b5f0a722e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.1.5/clyote-0.1.5-linux-arm64.tar.gz"
      sha256 "42024ee96e2b4858338c269ca11c48526a3108d2e00aee404af404aead7ca8cf"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.1.5/clyote-0.1.5-linux-amd64.tar.gz"
      sha256 "e60876fe70f147ca44d998753c4985707c58a3d7ba20edf6f5ff86e1b83bd6d8"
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
