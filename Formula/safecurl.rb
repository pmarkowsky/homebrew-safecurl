class Safecurl < Formula
  desc "Curl-like HTTP client gated by Safari Safe Browsing"
  homepage "https://github.com/pmarkowsky/safecurl"
  url "https://github.com/pmarkowsky/safecurl/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "8b7dff2e24244c426aca11b74237d6aa29111af4b637e3854f5f46cff220c911"
  license "Apache-2.0"
  head "https://github.com/pmarkowsky/safecurl.git", branch: "main"

  bottle do
    root_url "https://github.com/pmarkowsky/homebrew-safecurl/releases/download/safecurl-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5ddcfdbbaa143c5a4f19e8029ee7967c05ce27e9f3bdac8091e8fdd9338ca614"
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
