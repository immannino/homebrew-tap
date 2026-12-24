# Homebrew formula template for the sqlgarden CLI. The Homebrew workflow
# (.github/workflows/homebrew.yml) fills in the version and checksums when a
# release is published and pushes it to github.com/immannino/homebrew-tap as
# Formula/sqlgarden.rb. Users then run:
#   brew install immannino/tap/sqlgarden
class Sqlgarden < Formula
  desc "Command-line tool for sql.garden workspaces, tests, connections and settings"
  homepage "https://sql.garden"
  version "0.6.0"
  license "GPL-3.0-only"

  on_macos do
    url "https://github.com/immannino/sql.garden/releases/download/v0.6.0/sqlgarden-macos-universal.zip"
    sha256 "9974f70865020c3e1734be23cf372ad01ec3048962d6ed7dc61eb29a87626aee"
  end

  on_linux do
    on_intel do
      url "https://github.com/immannino/sql.garden/releases/download/v0.6.0/sqlgarden-linux-amd64.tar.gz"
      sha256 "feb81b81a5edf4ab8714f12780b397c9c2916d85ff188a7e090f5d1e9680f444"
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
