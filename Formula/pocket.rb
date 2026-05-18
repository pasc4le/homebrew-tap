class Pocket < Formula
  desc "Simple file clipboard for your terminal"
  homepage "https://github.com/pasc4le-ai-sandbox/pocket"
  url "https://github.com/pasc4le-ai-sandbox/pocket/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "17693998b5bee39bd39186d5056157264944b0000a532e02eb7fda08fa65b073"
  license "EUPL-1.2"

  bottle do
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5eac843387572c20ad141a228c2c450b77fd1b209f8e196df7d919c8e044f9fa"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    assert_match "pocket is a file-based clipboard for your terminal",
                 shell_output("#{bin}/pocket --help")
  end
end
