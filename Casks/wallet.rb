cask "wallet" do
  version "0.4.1"
  sha256 "b117a6a6c3bf7964137169d6776f2cecc99673938d455b6e796b8c36d238f3d6"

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
