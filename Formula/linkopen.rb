class Linkopen < Formula
  desc "Turn app links like obsidian:// into https links that stay clickable"
  homepage "https://linkopen.app"
  url "https://registry.npmjs.org/linkopen/-/linkopen-0.1.0.tgz"
  sha256 "f91945dbf996bc7bb9e1df49ee11dd8e3196dfd29efa9151d76c3f7453689a22"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal "https://linkopen.app/1/slack%3A%2F%2Fopen",
                 shell_output("#{bin}/linkopen slack://open").chomp
  end
end
