class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.0/astrofetch-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2fce2520b51adb8f5c1671627512561dcde6672c20ff0b8d8bf77e6b2dc1f3c"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.0/astrofetch-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "10c85d3a300dd9e15ec97740b7d675ffee2dc8a625417a34de15d09c31c78bc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.0/astrofetch-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2e8bd0e5afb191f5da10299e650bf8a31c10fae2e53e2d3e15d2acbba795d03"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.0/astrofetch-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9624d694dfb5cf516ae8e3bc25ccf8badbd7df42fd3bbd24f332f4a4577b4ca7"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 1.0.0", shell_output("#{bin}/astrofetch --version")
  end
end
