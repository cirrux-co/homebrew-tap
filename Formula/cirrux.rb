class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.63.1"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.1/cirrux-darwin-arm64.tar.gz"
      sha256 "0b03f94198bafde48fa422ed55fed7a5edf281798650d0f524e3c48b79e62327"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.1/cirrux-darwin-x64.tar.gz"
      sha256 "fdd7242a3138ff70047245ae3ca0914b3afd8cc1b18618688d3394c296be95c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.1/cirrux-linux-x64.tar.gz"
      sha256 "62eca38507f21246762e584e92d9ed8223d28b0193b7463a068ee92b1fa78436"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.1/cirrux-linux-arm64.tar.gz"
      sha256 "a1cbdb9b3e5dc75cadd03aa3c7965a2365ca509223b05f3a7aa2c56a06272df9"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
