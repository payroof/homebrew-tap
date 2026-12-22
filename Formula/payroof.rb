class Payroof < Formula
  desc "Watch-only crypto payment references, scanning and signed webhooks"
  homepage "https://github.com/payroof/payroof"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.6.0/payroof-aarch64-apple-darwin.tar.gz"
      sha256 "8221f8e077c06f6a601dda0b1b9d002a7f8795f4f97e3e5e707064fca70b1b98"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.6.0/payroof-x86_64-apple-darwin.tar.gz"
      sha256 "b5e58283db2358d6837bfc6dbf100cb81ab8b26d2a9dd24824b7db970a90ffe9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.6.0/payroof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17315815af2f118c0f7c6908959035d4520aedf748db0250c81a1b448957b227"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.6.0/payroof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0608c881a19e30d583a574c1762216751dbea669d54b21c61e0831998f0dc4b6"
    end
  end

  def install
    bin.install "payroof"
  end

  test do
    shell_output("#{bin}/payroof healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
