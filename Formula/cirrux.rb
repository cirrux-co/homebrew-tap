class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.64.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.64.0/cirrux-darwin-arm64.tar.gz"
      sha256 "c714f69632def681305b246148b46424797e99494e284b0abd19173fef414027"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.64.0/cirrux-darwin-x64.tar.gz"
      sha256 "2f0e0041cc1b179e7880770100ffd5b1394a8c888d3eff244e30424ab5d6f085"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.64.0/cirrux-linux-x64.tar.gz"
      sha256 "e460c444df093c7d6252f002ac26b3132cd394839d37214cc83335f90b8fd1a2"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.64.0/cirrux-linux-arm64.tar.gz"
      sha256 "ffacf20a483a604c25b48b02f2d275ec259ae9562f009cfc24818cfb8595e4c8"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
