class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.63.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.0/cirrux-darwin-arm64.tar.gz"
      sha256 "6ca0dd9f0857b681677bbbd9daf99ae77f6d9fa048b8f5522292169b0386f857"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.0/cirrux-darwin-x64.tar.gz"
      sha256 "1b5529b16ede34164bf3ddf8862ef312c7299aa169cfde14805339e1458205bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.0/cirrux-linux-x64.tar.gz"
      sha256 "3a08c2f7e4f8f269beb216914a13c6b843d50dea0018e0be6e414c9b435a241b"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.63.0/cirrux-linux-arm64.tar.gz"
      sha256 "a1b4aab0ccab1573cab6dc2599fe6cf85fa565893e01e752e01ca85799f9ead6"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
