# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.209.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.209.0/bird-darwin-amd64.tar.gz"
      sha256 "5c2f280496e12fb8816c6b89355add873c7d96a862c34753f50e5146804f4b1e"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.209.0/bird-darwin-arm64.tar.gz"
      sha256 "cc4c32e58da8d058206d23f1e40dbee33a2e72a2d6685df095e6f27c3bac7ab1"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.209.0/bird-linux-amd64.tar.gz"
      sha256 "3daa0ae7b5c623c4b7ec3221704e45b5cd2721e1bde2c06020cd7a4f999a172b"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.209.0/bird-linux-arm64.tar.gz"
      sha256 "9f030bcce54295f77e861d4f55116b5869c0de7425f214505adb0fde67fe23f6"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  def caveats
    <<~EOS
      Authenticate before use:
        bird auth login
    EOS
  end

  test do
    system "#{bin}/bird", "--version"
  end
end
