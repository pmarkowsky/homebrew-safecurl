class Safecurl < Formula
  desc "Curl-like HTTP client gated by Safari Safe Browsing"
  homepage "https://github.com/pmarkowsky/safecurl"
  url "https://github.com/pmarkowsky/safecurl/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "8b7dff2e24244c426aca11b74237d6aa29111af4b637e3854f5f46cff220c911"
  license "Apache-2.0"
  head "https://github.com/pmarkowsky/safecurl.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safecurl --version")
  end
end
