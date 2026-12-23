# Homebrew formula template for the sqlgarden CLI. The Homebrew workflow
# (.github/workflows/homebrew.yml) fills in the version and checksums when a
# release is published and pushes it to github.com/immannino/homebrew-tap as
# Formula/sqlgarden.rb. Users then run:
#   brew install immannino/tap/sqlgarden
class Sqlgarden < Formula
  desc "Command-line tool for sql.garden workspaces, tests, connections and settings"
  homepage "https://sql.garden"
  version "0.5.3"
  license "GPL-3.0-only"

  on_macos do
    url "https://github.com/immannino/sql.garden/releases/download/v0.5.3/sqlgarden-macos-universal.zip"
    sha256 "d9593d71c89a79997f9aaa57601d0028037302f3c323fbda69b36786860becf4"
  end

  on_linux do
    on_intel do
      url "https://github.com/immannino/sql.garden/releases/download/v0.5.3/sqlgarden-linux-amd64.tar.gz"
      sha256 "e361207b3ff9220debd3b3133a8f525e79df6afdfb486380010b90d339401aec"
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
