class Dbguardian < Formula
  desc "Stops Claude Code from running destructive or very slow SQL"
  homepage "https://github.com/MarcosAlvesTJr/dbguardian"
  url "https://github.com/MarcosAlvesTJr/dbguardian/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "49c3008055daaea2b5ad874052877cfb03540e2bae84d39bacce5b065406d8e7"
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
