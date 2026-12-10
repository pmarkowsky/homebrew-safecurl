class Safecurl < Formula
  desc "Curl-like HTTP client gated by Safari Safe Browsing"
  homepage "https://github.com/pmarkowsky/safecurl"
  url "https://github.com/pmarkowsky/safecurl/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "5747b238f2c9707b15ecd5a0ff574c9d3bf7689217904072c040e477c55dc628"
  license "Apache-2.0"
  head "https://github.com/pmarkowsky/safecurl.git", branch: "main"

  bottle do
    root_url "https://github.com/pmarkowsky/homebrew-safecurl/releases/download/safecurl-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5a1104117842d8f319bebd8d7b50d8540d20a190169c6a1826b7c14ad246a42a"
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
