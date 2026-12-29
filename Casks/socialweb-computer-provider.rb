cask "socialweb-computer-provider" do
  version "0.0.21"
  sha256 "c600b6a57840bb36ce9ccc993f43c0117591f3a05afb8fbf6911e71c62df03b6"

  url "https://socialweb-computer-bucket.chadig.com/downloads/#{sha256}/socialweb-computer-provider-#{version}.dmg"
  name "socialweb.computer Provider"
  desc "Rents out VMs on the socialweb.computer market"
  homepage "https://socialweb.computer/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "socialweb.computer Provider.app"

  caveats <<~EOS
    The app rents out this Mac's CPU and memory and needs a sign-in:
      https://socialweb.computer/docs/bidder.html#on-a-mac

    After an upgrade, quit the app and open it again. Until then the old version runs on.
    To go on with rented VMs, choose "Keep providing" when you quit (or set it in Settings > General).

    Before you uninstall, open the app: Settings > Advanced > "Uninstall...".
    That ends rented VMs and deletes the bidder's identity.
    To keep the identity, switch "Provide compute" off and quit the app instead. That ends rented VMs too.
    Without either, the bidder and its VMs can run on without the app, at most until you log out.
  EOS
end
