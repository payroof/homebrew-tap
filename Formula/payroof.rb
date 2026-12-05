class Payroof < Formula
  desc "Watch-only crypto payment references, scanning and signed webhooks"
  homepage "https://github.com/payroof/payroof"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.4.0/payroof-aarch64-apple-darwin.tar.gz"
      sha256 "fcb98d1c1083cdadc52d2c1bca73a54dc5821db8efbd179cf64d84005bc0d61b"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.4.0/payroof-x86_64-apple-darwin.tar.gz"
      sha256 "3ed10b74d84d9947d06bb268bed44115c904a24a2fb579817a3b5e039c798666"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.4.0/payroof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31743c73066300a5cb59236643b0982e62aa4fb3f0550ecd0236a6704bba672e"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.4.0/payroof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98a8dd5cf80af1a97a46339ac92dbf84b4f9285b816f10276ac87554f98cc655"
    end
  end

  def install
    bin.install "payroof"
  end

  test do
    shell_output("#{bin}/payroof healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
