# Homebrew formula template for the sqlgarden CLI. The Homebrew workflow
# (.github/workflows/homebrew.yml) fills in the version and checksums when a
# release is published and pushes it to github.com/immannino/homebrew-tap as
# Formula/sqlgarden.rb. Users then run:
#   brew install immannino/tap/sqlgarden
class Sqlgarden < Formula
  desc "Command-line tool for sql.garden workspaces, tests, connections and settings"
  homepage "https://sql.garden"
  version "0.13.0"
  license "GPL-3.0-only"

  on_macos do
    url "https://github.com/immannino/sql.garden/releases/download/v0.13.0/sqlgarden-macos-universal.zip"
    sha256 "da77acbfd72c9af951bd4b3bc969bf92997edafe3c37436dce3ec9aa0452eb7f"
  end

  on_linux do
    on_intel do
      url "https://github.com/immannino/sql.garden/releases/download/v0.13.0/sqlgarden-linux-amd64.tar.gz"
      sha256 "2a301ca6ba50993ceee7d63dec58b53573c6937eb53bf0311e600784a2d22808"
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
