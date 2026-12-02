# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.191.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.191.2/bird-darwin-amd64.tar.gz"
      sha256 "57fa82c20bf080eddf84a9a65a47cb19f5a7e56a5c0963b1a3074027dc327216"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.191.2/bird-darwin-arm64.tar.gz"
      sha256 "abff851ab2d2c355978487ac415ebd89e82f14301bad4854bdec6d6b337be686"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.2/bird-linux-amd64.tar.gz"
      sha256 "7ec288fe268a1f78539a0085154210511ce7983e42a3ec2f112a097e78fded2c"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.2/bird-linux-arm64.tar.gz"
      sha256 "ad13409a492eca186fce5f124cd68c72208b5a93e93d3cadd556f9318f8036ea"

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
