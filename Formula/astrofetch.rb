class Astrofetch < Formula
  desc "ScreenFetch-inspired terminal app with procedural astrophysical ASCII art"
  homepage "https://github.com/elacerda/astrofetch"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.3.1/astrofetch-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "5dd0cb56a0b3f82b1a38ff351323af019ae561aa7bded4142407e311853e61b8"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.3.1/astrofetch-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "b0d1a2946d688c3ee8da9bfcca19b5959898201120188169c0865876cf5b502e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/elacerda/astrofetch/releases/download/v0.3.1/astrofetch-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "766bd68bffc244c45d98e15293519018f4944a44fa2639a7fa4d705b85235f7a"
    else
      url "https://github.com/elacerda/astrofetch/releases/download/v0.3.1/astrofetch-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24f3de878efe58a3ed5d86fcb2c1cfe9fbf0e7572e9279b5dbfcf4290dbca7ee"
    end
  end

  def install
    bin.install "astrofetch"
  end

  test do
    assert_match "astrofetch 0.3.1", shell_output("#{bin}/astrofetch --version")
  end
end
