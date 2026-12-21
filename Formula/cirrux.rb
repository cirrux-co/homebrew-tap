class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.65.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.0/cirrux-darwin-arm64.tar.gz"
      sha256 "1106daf2bc4e944a34fb3e48c9113559de0547ff482b7b9d463454289c274e60"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.0/cirrux-darwin-x64.tar.gz"
      sha256 "e2b64eae34128e1f281023a3387af7232d9b82b4e1147d1025d4d9719a73ca23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.0/cirrux-linux-x64.tar.gz"
      sha256 "b42648b1116847bad614bb6b6d3001eeeffe9b697ceabfd775f3138812a7e9fa"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.0/cirrux-linux-arm64.tar.gz"
      sha256 "98c765be05a947dd35514aea9b051a85cff23b4945e1806eeda2b9eef0681873"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
