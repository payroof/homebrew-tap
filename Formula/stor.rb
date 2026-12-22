class Stor < Formula
  desc "Storefronts with exact crypto checkout and confirmed delivery"
  homepage "https://github.com/payroof/stor"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/payroof/stor/releases/download/v0.4.0/stortop-aarch64-apple-darwin.tar.gz"
      sha256 "1c93334d285e80fda3281ec74938abdbdafc83a42c127030edc577c859cbbbe2"
    end
    on_intel do
      url "https://github.com/payroof/stor/releases/download/v0.4.0/stortop-x86_64-apple-darwin.tar.gz"
      sha256 "0de79173270d43424942547e0d6df722929a9a75c572179255895e75b2c9f613"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/payroof/stor/releases/download/v0.4.0/stortop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b40495035a9c2a80c15d2295bc47f915a97114771d874f98c7b6a6200e4fe9cf"
    end
    on_intel do
      url "https://github.com/payroof/stor/releases/download/v0.4.0/stortop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57a458c17c76fbf4c3daf636d7c817f87a0d3ff79448ca9339ef3991d73d347c"
    end
  end

  def install
    bin.install "stortop"
  end

  test do
    shell_output("#{bin}/stortop healthcheck http://127.0.0.1:9/readyz 2>&1", 1)
  end
end
