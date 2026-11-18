class Cirrux < Formula
  desc "CLI for Cirrux email"
  homepage "https://cirrux.co"
  version "0.60.0"

  on_macos do
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.60.0/cirrux-darwin-arm64.tar.gz"
      sha256 "8040d01b479d18b6e0fc6619c161ae19053dcbc91c80f5a80cee8b58eec454f6"
    end
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.60.0/cirrux-darwin-x64.tar.gz"
      sha256 "8018b54d3277a69bce78b954a99f370b2f794a606c0d8979db2741771961249f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cirrux-co/cli/releases/download/v0.60.0/cirrux-linux-x64.tar.gz"
      sha256 "dd812c7761284ec60fdfef931215ab47a834ec8b1c38058e5976fabbfa40f6c3"
    end
    on_arm do
      url "https://github.com/cirrux-co/cli/releases/download/v0.60.0/cirrux-linux-arm64.tar.gz"
      sha256 "76d6ac14785fb0f2da357ea1ff0e2508e730fea159ae111fb8840afeecbbeb72"
    end
  end

  def install
    bin.install "cirrux"
  end

  test do
    assert_match "cirrux", shell_output("#{bin}/cirrux --help")
  end
end
