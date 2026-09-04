class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.4.0/astrofetch-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "38aa4e4d4c161e79b10ff7d819cdd2dbeb4e573c405faf536c5beb8d4ff37161"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.4.0/astrofetch-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "0fc3b14c17aac112d9dee601baf1a92f74ffc133910e53d1761f0af6da3e6dbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.4.0/astrofetch-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1390a3b7c9df24163f367981181db8330dc7e258b0eb5cbb89445c7af73aab65"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.4.0/astrofetch-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33587b68d78db5b16e7cef8123502282439716cd4fdd91bbd5a96a62302c0b6b"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 0.4.0", shell_output("#{bin}/astrofetch --version")
  end
end
