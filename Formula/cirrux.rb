class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.65.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.1/cirrux-darwin-arm64.tar.gz"
      sha256 "bd2f672cf63b5dc16b4dcfc7ec9f99b906e619f5af2cda0b04ba075be04c2002"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.1/cirrux-darwin-x64.tar.gz"
      sha256 "2a7f080a05041b3b14d93b15fe11a5afd1dc2e503d6b7b9c4da0cf410cab5107"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.1/cirrux-linux-x64.tar.gz"
      sha256 "68fdf620f0e9fce950ed1e32f61269b632cdc05ef12ff528aa59fa4c230fe8ff"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.65.1/cirrux-linux-arm64.tar.gz"
      sha256 "1aac1c9fa1d949fb57ee433dc3b5850631a709a3540a902f9c0b08b481e94ec8"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
