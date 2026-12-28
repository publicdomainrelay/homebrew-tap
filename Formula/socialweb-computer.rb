class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/6dae48acde1d69a329a79456a6caecf8bbbc71665d6dcae69e8e54856a806d69/socialweb-computer-darwin-arm64"
  version "0.0.21"
  sha256 "6dae48acde1d69a329a79456a6caecf8bbbc71665d6dcae69e8e54856a806d69"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.21/1595c470689a"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "d7fecfe52f58899d9ab058f4ce4e402e39aabfc8ca672b908dac0add92e01237"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "ba7823e3a011be427ea01c7a77566ce6a4518d4f91acb4b2808df83eaa29c607"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "a1c150558199b543cdb0e94ddd6f2cb127da98a0c7fcf4b97166cbd84ea1e922"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/6061fe74c30efe39a7566bf53b5ef6adb4c4799ced39c309aea58d6305fbed41/socialweb-computer-linux-arm64"
      sha256 "6061fe74c30efe39a7566bf53b5ef6adb4c4799ced39c309aea58d6305fbed41"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/d1855329c84b59cd816aae8779efa761591313db44c25e48c984cc104b336fbb/socialweb-computer-linux-amd64"
      sha256 "d1855329c84b59cd816aae8779efa761591313db44c25e48c984cc104b336fbb"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
