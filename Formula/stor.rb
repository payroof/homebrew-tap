class Stor < Formula
  desc "Storefronts with exact crypto checkout and confirmed delivery"
  homepage "https://github.com/payroof/stor"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/stor/releases/download/v0.5.0/stortop-aarch64-apple-darwin.tar.gz"
      sha256 "f43d94b9526f67775f9fdbac27a0b21a20a1ccb565b782a951d080014fa11498"
    end
    on_intel do
      url "https://github.com/payroof/stor/releases/download/v0.5.0/stortop-x86_64-apple-darwin.tar.gz"
      sha256 "2a123a3e741027707e44caae816ab9ef6eb988c227ffc90ac43dcc65a5dfcd8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/stor/releases/download/v0.5.0/stortop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abb81f7080c2bf2c4967656de46099b35f8ef97e89516bcb85690c9afdda668c"
    end
    on_intel do
      url "https://github.com/payroof/stor/releases/download/v0.5.0/stortop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9077b762e3ccc8950958e05cb78ce5795c0c75b850e906ab6d94561f350a9c72"
    end
  end

  def install
    bin.install "stortop"
  end

  test do
    shell_output("#{bin}/stortop healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
