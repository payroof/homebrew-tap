class Roofer < Formula
  desc "Run the local Payroof stack and its end-to-end tests"
  homepage "https://github.com/payroof/roofer"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/roofer/releases/download/v0.2.0/roofer-aarch64-apple-darwin.tar.gz"
      sha256 "da58296cef1f7974de3928a99fb7ad9e9222c5173c5a19d9b31efbc8b728e5f2"
    end
    on_intel do
      url "https://github.com/payroof/roofer/releases/download/v0.2.0/roofer-x86_64-apple-darwin.tar.gz"
      sha256 "81fab41119d7cc5fcf13a9951782c625cc439fd82c9869479383bc5cf077d260"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/roofer/releases/download/v0.2.0/roofer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d353ad0605d65565a3207ff640075edadf174d1483e0d9131d1ce01b54f34db2"
    end
    on_intel do
      url "https://github.com/payroof/roofer/releases/download/v0.2.0/roofer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f5824c928eddeb248feddd0c857e5e53b60cd89b8906ef82e1aa1ad1f6563b2"
    end
  end

  def install
    bin.install "roofer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roofer --version")
  end
end
