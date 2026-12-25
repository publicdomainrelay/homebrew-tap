class SocialwebComputer < Formula
  desc "Request and provide VMs on an atproto compute market"
  homepage "https://socialweb.computer/"
  url "https://socialweb-computer-bucket.chadig.com/downloads/90a801f8074eb29131dce611c4e2de5c2c7f9efeb196e9636fb953cc75173e3f/socialweb-computer-darwin-arm64"
  version "0.0.16"
  sha256 "90a801f8074eb29131dce611c4e2de5c2c7f9efeb196e9636fb953cc75173e3f"
  license "Unlicense"

  bottle do
    root_url "https://socialweb-computer-bucket.chadig.com/homebrew/v0.0.16/1e4a99e2c7b1"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "adff0018b3cb1f640d7ef9fef59e6d05438707cae34241e5c4c1aa123b6a15ab"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "b48c7d248d5c8c110eef7416c5ffd66de59b426d1a4e846af25a622b25efd6d8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "4d29d6aea92f2a35d2e2628a9cf72d1eab76bb59006608fed130eb06edcd4a79"
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://socialweb-computer-bucket.chadig.com/downloads/8d26f2563bc8544ec89db61191055d06723605914a081edb2fc9a494979aa8e9/socialweb-computer-linux-arm64"
      sha256 "8d26f2563bc8544ec89db61191055d06723605914a081edb2fc9a494979aa8e9"
    end
    on_intel do
      url "https://socialweb-computer-bucket.chadig.com/downloads/c3e27f57fc668ca283f35218ad120918fb0c522640c58884d3963e91d6b4e4b4/socialweb-computer-linux-amd64"
      sha256 "c3e27f57fc668ca283f35218ad120918fb0c522640c58884d3963e91d6b4e4b4"
    end
  end

  def install
    bin.install Dir["socialweb-computer-*"].first => "socialweb-computer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/socialweb-computer version")
  end
end
