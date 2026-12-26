class Payroof < Formula
  desc "Watch-only crypto payment references, scanning and signed webhooks"
  homepage "https://github.com/payroof/payroof"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.7.0/payroof-aarch64-apple-darwin.tar.gz"
      sha256 "6e594d102a6044e86bfc917d1f0c7f80f6e0b1832c5ea0a07725324c2716ab3c"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.7.0/payroof-x86_64-apple-darwin.tar.gz"
      sha256 "1e94eb5a49664aeff7fcc1d943673b6d2fc231b1e92d3865fa8bf385b64b10ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.7.0/payroof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43d7221ae379f3505fe0dca4773d2f9c5d4dacb5f5adbb47ec096ebb472d5a81"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.7.0/payroof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4920647cda4b78df5067501701b2a96daeea118c8a0130f83dc9d26db9dd7a6a"
    end
  end

  def install
    bin.install "payroof"
  end

  test do
    shell_output("#{bin}/payroof healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
