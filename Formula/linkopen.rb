class Linkopen < Formula
  desc "Turn app links like obsidian:// into https links that stay clickable"
  homepage "https://linkopen.app"
  url "https://registry.npmjs.org/linkopen/-/linkopen-0.1.3.tgz"
  sha256 "8b316c475c2ff79b515c33aa41fb5b206f925e563858c0d758041f3c40064ef4"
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
