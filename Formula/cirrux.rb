class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.59.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.59.0/cirrux-darwin-arm64.tar.gz"
      sha256 "60057bdd701238fb798980dddbf4c58d05b2545d7575b91d43675c0e2328f1c7"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.59.0/cirrux-darwin-x64.tar.gz"
      sha256 "c89142d3191098bd44256260eeaf2ece80b92742e61241566661c20523931a5b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.59.0/cirrux-linux-x64.tar.gz"
      sha256 "d7966170bee117e7eaf192f496255c816e084fd2df308dcb0a1901f790b49381"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.59.0/cirrux-linux-arm64.tar.gz"
      sha256 "4b2ce1c9f80f45a568956620859547bf3d32e59086c189b19ca4238aef374785"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
