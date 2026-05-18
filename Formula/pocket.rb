class Pocket < Formula
  desc "A dead-simple file clipboard for your terminal"
  homepage "https://github.com/pasc4le-ai-sandbox/pocket"
  url "https://github.com/pasc4le-ai-sandbox/pocket/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "17693998b5bee39bd39186d5056157264944b0000a532e02eb7fda08fa65b073"
  license "EUPL-1.2"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    assert_match "pocket is a file-based clipboard for your terminal",
                 shell_output("#{bin}/pocket --help")
  end
end
