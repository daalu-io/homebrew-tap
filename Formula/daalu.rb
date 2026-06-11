# Homebrew formula for the Daalu CLI.
#
#   brew install daalu-io/tap/daalu
#
# Installs the prebuilt single-file `daalu` binary from the daalu-io/cli
# GitHub Release. v0.1.0 ships linux-x64; macOS/arm builds land via the CI
# matrix and will be added here as their assets are published.
class Daalu < Formula
  desc "Daalu coding agent for your terminal"
  homepage "https://daalu.io"
  version "0.1.0"

  on_linux do
    on_intel do
      url "https://github.com/daalu-io/cli/releases/download/cli-v0.1.0/daalu-linux-x64.tar.gz"
      sha256 "e665a97ea0b48d3518c7b0340cdcfc47067735d1171f922b2cc796a2cd16255b"
    end
  end

  def install
    bin.install "daalu"
  end

  test do
    assert_match "daalu #{version}", shell_output("#{bin}/daalu --version")
  end
end
