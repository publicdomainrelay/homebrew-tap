class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/e904969c991c6a39958722be43a297531eb3099b497118c5ac3b5167ceab7687/socialweb-computer-darwin-arm64"
  version "0.0.18"
  sha256 "e904969c991c6a39958722be43a297531eb3099b497118c5ac3b5167ceab7687"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.18/a2c356135a3e"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "2acbfaa83d2380536e7413d41c58824c11c27848d72a434b93979c3c35e68952"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "1dd153a47398d0f63e03198fca03a40a928284d037607f576a7414399a6ffa07"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "3762879a00c5e242d50367d33abcf141142dbb1ff752542e8fcdda28be4f1921"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/79716fc4bffac6353d093be118c278458cb6513c33b6ef0f672c89721138cea7/socialweb-computer-linux-arm64"
      sha256 "79716fc4bffac6353d093be118c278458cb6513c33b6ef0f672c89721138cea7"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/57af626d06942712616fb82ece74668ef4c5dd6c5747246af05b9ca12f166d19/socialweb-computer-linux-amd64"
      sha256 "57af626d06942712616fb82ece74668ef4c5dd6c5747246af05b9ca12f166d19"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
