class Linkopen < Formula
  desc "Turn app links like obsidian:// into https links that stay clickable"
  homepage "https://linkopen.app"
  url "https://registry.npmjs.org/linkopen/-/linkopen-0.1.2.tgz"
  sha256 "c9d406dd5a8aedd7a9b5fed9e26784293f57d37db13d2db4d4b09102e69a169a"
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
