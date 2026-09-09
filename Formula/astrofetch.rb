class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.5.0/astrofetch-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "12fe64fd813ef6ea061151fb56aea8e7c50b3a9a24fe26f2afb12205ed986fca"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.5.0/astrofetch-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "ecb6e0aafc3801d2d8ee4cd0b1ace8d469851e83f1fbf28f3ba812af1a6663d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.5.0/astrofetch-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca9a838b0597f53fba32b73c60e642f9696cba91ec112315335e94aea4a343e4"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.5.0/astrofetch-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c583d6df54da39ed35742788aba328142a1799921b1e2abba34feaca16e3e9b2"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 0.5.0", shell_output("#{bin}/astrofetch --version")
  end
end
