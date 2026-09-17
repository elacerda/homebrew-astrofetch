class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.1.0/astrofetch-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "055c82c422c543e02a7f6ce4b2267afece634ac9e8ac204d69b33f07d0df4fb8"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.1.0/astrofetch-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "440065761bd88e8898b7d4a4b90e56c7a99d11cd323a9aeaad6d47018dd3268a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v1.1.0/astrofetch-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a96aa459b4e9bed45e3c5ae343d5c90ca296291a48fe5e801dfa211c9067024"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v1.1.0/astrofetch-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d1bb35ab6966a78d5e2d5be0d2101b2ffa40caf028453a3f1c8d10b6b4b526f"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 1.1.0", shell_output("#{bin}/astrofetch --version")
  end
end
