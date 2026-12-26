class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/b316e7ad0c679186a799a28a905a3f4546c73ae588a5de70b46803459becf90d/socialweb-computer-darwin-arm64"
  version "0.0.17"
  sha256 "b316e7ad0c679186a799a28a905a3f4546c73ae588a5de70b46803459becf90d"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.17/711d7110f0db"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "5da515ac6b77f58f65e0583dff82c7211434f40fd66ea7326fd6ad504cdb845e"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "b0c0f86b62bfbe0f2fb4e3b2e8c8e91efd9c95ee13f6e2ab1a38d02ee56a32dc"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "9b2cb009dbce3dabbf2f056455fd29114e0e0b686624aaf7d2ee39cba4c34aba"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/02c7ac4c86ab42c8991db72338fa97b805f6a47f6d9aa7a97f34551e7956e387/socialweb-computer-linux-arm64"
      sha256 "02c7ac4c86ab42c8991db72338fa97b805f6a47f6d9aa7a97f34551e7956e387"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/a7149ad315fc879d1b11a9f7e7df09f0774387d41725c998fcc2d9db0f1ed794/socialweb-computer-linux-amd64"
      sha256 "a7149ad315fc879d1b11a9f7e7df09f0774387d41725c998fcc2d9db0f1ed794"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
