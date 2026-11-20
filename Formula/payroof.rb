class Payroof < Formula
  desc "Watch-only crypto payment references, scanning and signed webhooks"
  homepage "https://github.com/payroof/payroof"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.3.2/payroof-aarch64-apple-darwin.tar.gz"
      sha256 "2e2c5c94dc02901a41d1b915d6dbba63db964d97c3a648739cb3331f94552589"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.3.2/payroof-x86_64-apple-darwin.tar.gz"
      sha256 "60fb34f1e3917515d477dbdcc205f31af69b6bed8c1e6e3f7822f080bd013b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/payroof/releases/download/v0.3.2/payroof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f65ed19362cdd03c008a1181272ccc0e5d5dbc706f993f833391da1358f4ce4"
    end
    on_intel do
      url "https://github.com/payroof/payroof/releases/download/v0.3.2/payroof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8be22c1c271e60f3748f478e9832ed4ba4167bd8af95460298d57e0f43aba288"
    end
  end

  def install
    bin.install "payroof"
  end

  test do
    shell_output("#{bin}/payroof healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
