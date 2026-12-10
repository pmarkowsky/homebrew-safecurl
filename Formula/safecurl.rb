class Safecurl < Formula
  desc "Curl-like HTTP client gated by Safari Safe Browsing"
  homepage "https://github.com/pmarkowsky/safecurl"
  url "https://github.com/pmarkowsky/safecurl/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "8c775c03f4b61607b899b22bc4f782b4a51a4360c457d77e96ebe9e86bf1367a"
  license "Apache-2.0"
  head "https://github.com/pmarkowsky/safecurl.git", branch: "main"

  bottle do
    root_url "https://github.com/pmarkowsky/homebrew-safecurl/releases/download/safecurl-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "308f6166eaf6f99be49710274c8b80b77c68811a62ea0002eafed605dfffaee7"
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safecurl --version")
  end
end
