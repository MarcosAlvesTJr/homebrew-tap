class Dbguardian < Formula
  desc "Stops Claude Code from running destructive or very slow SQL"
  homepage "https://github.com/MarcosAlvesTJr/dbguardian"
  url "https://github.com/MarcosAlvesTJr/dbguardian/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "b60921af842d27466d93754e69dd31296abcc0e1ee3cff26bc066f212a2201a3"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/dbguardian"
  end

  test do
    assert_equal "allowed", shell_output("#{bin}/dbguardian check 'SELECT 1'").strip
    assert_match "DELETE is not allowed", shell_output("#{bin}/dbguardian check 'DELETE FROM t' 2>&1", 1)
  end
end
