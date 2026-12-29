# Homebrew formula template for the sqlgarden CLI. The Homebrew workflow
# (.github/workflows/homebrew.yml) fills in the version and checksums when a
# release is published and pushes it to github.com/immannino/homebrew-tap as
# Formula/sqlgarden.rb. Users then run:
#   brew install immannino/tap/sqlgarden
class Sqlgarden < Formula
  desc "Command-line tool for sql.garden workspaces, tests, connections and settings"
  homepage "https://sql.garden"
  version "0.15.0"
  license "GPL-3.0-only"

  on_macos do
    url "https://github.com/immannino/sql.garden/releases/download/v0.15.0/sqlgarden-macos-universal.zip"
    sha256 "b449ead146835bc88f6ce3ba26f88d6bbdef87a6e321b79c126bcb9b4ed00d2b"
  end

  on_linux do
    on_intel do
      url "https://github.com/immannino/sql.garden/releases/download/v0.15.0/sqlgarden-linux-amd64.tar.gz"
      sha256 "d683ebca0f6a895c49ee8dcd985c4f31a13f3dddefffcc1366dd8c5442d2e5b8"
    end
  end

  def install
    bin.install "sqlgarden"
    generate_completions_from_executable(bin/"sqlgarden", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sqlgarden version")
    system bin/"sqlgarden", "init", testpath/"ws"
    system bin/"sqlgarden", "lint", testpath/"ws"
  end
end
