# Homebrew formula template for the sqlgarden CLI. The Homebrew workflow
# (.github/workflows/homebrew.yml) fills in the version and checksums when a
# release is published and pushes it to github.com/immannino/homebrew-tap as
# Formula/sqlgarden.rb. Users then run:
#   brew install immannino/tap/sqlgarden
class Sqlgarden < Formula
  desc "Command-line tool for sql.garden workspaces, tests, connections and settings"
  homepage "https://sql.garden"
  version "0.8.0"
  license "GPL-3.0-only"

  on_macos do
    url "https://github.com/immannino/sql.garden/releases/download/v0.8.0/sqlgarden-macos-universal.zip"
    sha256 "f34dca8488805b178b5a810889a2dae44b22edd4ccc9b567d881425cc9b42b8e"
  end

  on_linux do
    on_intel do
      url "https://github.com/immannino/sql.garden/releases/download/v0.8.0/sqlgarden-linux-amd64.tar.gz"
      sha256 "a2e11a7f478ad9f90ba87ee6631b7a1d3496b784f1421202a65ff4effa74b999"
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
