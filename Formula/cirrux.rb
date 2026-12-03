class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.62.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.62.0/cirrux-darwin-arm64.tar.gz"
      sha256 "23753ce8c121b9d00814f5285b314fc3dbf50a573b8bd90094170edeec2cb57e"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.62.0/cirrux-darwin-x64.tar.gz"
      sha256 "3d5d971b0f2da4cfcdb3b32ef6bc8dd76106a0c4d956fc55b2af2a33a9ff9caf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.62.0/cirrux-linux-x64.tar.gz"
      sha256 "c6f5b925a18351d0da09e79ab14e7937d7d332c76c409c0186f5628ebc980d7f"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.62.0/cirrux-linux-arm64.tar.gz"
      sha256 "e0b43a3894ef27299c457c5860a0f374a2bf4cda4d83047a338a49a28488a241"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
