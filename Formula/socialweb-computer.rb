class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/155a5ad163ed5dfb2d9009edcab191597d6f756904ca40f570c737d744bd17c3/socialweb-computer-darwin-arm64"
  version "0.0.19"
  sha256 "155a5ad163ed5dfb2d9009edcab191597d6f756904ca40f570c737d744bd17c3"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.19/3ba04084ba94"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "5e792b8cb7606f02e2602df87e2abc5236baea2078732fe6a6cfc9c2e57cd993"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "4816a7d1b203821ec3acb654b71829c08b3bfa04eb75dcb91c010ab93fb0492d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "ec565725f710e8ca31bec735500f256c423fa4789d0c581ffd02c522dddddb4c"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/f06085b842d749847cc7cbc43c0a307fa284ab62d6d382bfcbd7cb9450c36972/socialweb-computer-linux-arm64"
      sha256 "f06085b842d749847cc7cbc43c0a307fa284ab62d6d382bfcbd7cb9450c36972"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/6440b75ede1865f8f15bc2c461e42e59fefe688d14031b629a4d96ca844c22be/socialweb-computer-linux-amd64"
      sha256 "6440b75ede1865f8f15bc2c461e42e59fefe688d14031b629a4d96ca844c22be"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
