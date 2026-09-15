class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.1/astrofetch-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "9a7d0c41d27cb17f0d2a94323c8918c23f7c7fffbe278246e420b123536d9b0d"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.1/astrofetch-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "52f3133f87a4add5025a0cc0f94dc78460e62ca9236db7011f8ebd1a90a76332"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.1/astrofetch-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7819228abacafb32b13d00de9dc2d7f725ba3bc3710d85bd3bb39213a0b7f77d"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.0.1/astrofetch-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acaf6991e46ffda6381ad0c08425aacfda35af540d041a8af24bf5d98f2ecd43"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 1.0.1", shell_output("#{bin}/astrofetch --version")
  end
end
