class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/cd7914b24acc8e42c57e3bcc036019ff130940666136ae74a3b7be6d9bc9d696/socialweb-computer-darwin-arm64"
  version "0.0.15"
  sha256 "cd7914b24acc8e42c57e3bcc036019ff130940666136ae74a3b7be6d9bc9d696"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.15/bbd154944701"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "d974e2339d16ed4943240e2005a8a916cbe36bc2543d226e18ee09bf0fc61895"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "a42c095c41b50ad882cb1fc54a522b35f9263bf041c353bfe9922036928c3a23"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "bbab7fb6c3bba0558f657932bf1416139b5f3428babd05f33daa20780a9220a3"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/8dabbdc37c8b918cf894626bf8ac7e7f150ed160d6d289188a97a394b9063782/socialweb-computer-linux-arm64"
      sha256 "8dabbdc37c8b918cf894626bf8ac7e7f150ed160d6d289188a97a394b9063782"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/e932c59074133d0ed597bbd2991dd6c0ff41e05bccfba1fdbf288e5859bfcd47/socialweb-computer-linux-amd64"
      sha256 "e932c59074133d0ed597bbd2991dd6c0ff41e05bccfba1fdbf288e5859bfcd47"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
