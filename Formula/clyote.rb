# Written by dev/scripts/homebrew-formula.sh of clyote/clyote for the release v0.4.3.
class Clyote < Formula
  desc "Load data from APIs into files, object storage and databases"
  homepage "https://github.com/clyote/clyote"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.3/clyote-0.4.3-darwin-arm64.tar.gz"
      sha256 "4de70fe10cc4e2626e0b8b1d8c7558909f941ae7c473deb72cc4131a4615e268"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clyote/clyote/releases/download/v0.4.3/clyote-0.4.3-linux-arm64.tar.gz"
      sha256 "7ce022387a5f41daaba2a050d9cf50895e36da8efd7bc7d6a965e6e12e7051de"
    end
    on_intel do
      url "https://github.com/clyote/clyote/releases/download/v0.4.3/clyote-0.4.3-linux-amd64.tar.gz"
      sha256 "ce085d8abefebfb355bdc20502be71c6921a1de9365c294fee51f1c713cc3558"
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
