class Roofer < Formula
  desc "Run the local Payroof stack and its end-to-end tests"
  homepage "https://github.com/payroof/roofer"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/roofer/releases/download/v0.3.0/roofer-aarch64-apple-darwin.tar.gz"
      sha256 "b5dd00a4e130b2d9463c5a316c981e07ad3c39fa6e3d18372e33b26757ed6c86"
    end
    on_intel do
      url "https://github.com/payroof/roofer/releases/download/v0.3.0/roofer-x86_64-apple-darwin.tar.gz"
      sha256 "4e0da2c56c4c4166f642541c1f3bed7a899bf14ade332ee72b1af3a7618d325c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/roofer/releases/download/v0.3.0/roofer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8c3d68f52901aa2b1ed27008528889b78c1b7c0a3f25c36cb7794353453868a"
    end
    on_intel do
      url "https://github.com/payroof/roofer/releases/download/v0.3.0/roofer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41fb34bf4f54c656d0efc5cdffc2aa163bcacb6c72f75ba81db09300ccefbdae"
    end
  end

  def install
    bin.install "roofer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roofer --version")
  end
end
