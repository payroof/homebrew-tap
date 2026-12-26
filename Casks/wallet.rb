cask "wallet" do
  version "0.5.0"
  sha256 "3f0b102d0117a0cd2fcac0f53cffc3f4a785386035226ff0b239ba1b5ef6ede1"

  url "https://github.com/payroof/wallet/releases/download/v#{version}/Payroof.dmg"
  name "Payroof Wallet"
  desc "Self-custody crypto wallet for Payroof payments"
  homepage "https://github.com/payroof/wallet"

  depends_on macos: :sequoia

  app "Payroof.app"

  caveats <<~EOS
    Payroof Wallet is not notarized yet. On first launch, allow it in
    System Settings → Privacy & Security → Open Anyway.
  EOS
end
