class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/faa5b235a8d91c0eb42cd6738440370427c03d8b59efbc7d134c045175aba01b/socialweb-computer-darwin-arm64"
  version "0.0.20"
  sha256 "faa5b235a8d91c0eb42cd6738440370427c03d8b59efbc7d134c045175aba01b"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.20/d04c61e29901"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "d2a33dcd56d51ec37602b4f6441278740e1f0f35ce1f688fa6db813ed9bb8feb"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "8d9ee7977b168cce4a40a8434dc8c1e7d7e70f0cdf43261ab399c16df0a43226"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "517956e3a50a58477213f8896fda3bb78b9c52f56b898f2c0a58eaec6b7435c3"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/4974d290810ace84fa1be110de724be2304c684832e2d85e6b9bdba64cd2957a/socialweb-computer-linux-arm64"
      sha256 "4974d290810ace84fa1be110de724be2304c684832e2d85e6b9bdba64cd2957a"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/579e2ffb1883c02bd45e37b73d1f2e7dd6d1c8c58bcad46cebbb7b04852c0c96/socialweb-computer-linux-amd64"
      sha256 "579e2ffb1883c02bd45e37b73d1f2e7dd6d1c8c58bcad46cebbb7b04852c0c96"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
