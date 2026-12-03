# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.194.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.194.0/bird-darwin-amd64.tar.gz"
      sha256 "c6f45413c027af2f6a7da3d56a928356743309fd6bf6188beac35b4dcae08b58"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.194.0/bird-darwin-arm64.tar.gz"
      sha256 "0b18475dddb313d9c05d830860944af3d0bbc180f4b86c584092019b27e53ff5"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.194.0/bird-linux-amd64.tar.gz"
      sha256 "56a717bb9dcc61077fa55a7288e0fb8441729fca8d475d3d052ebb0a92124839"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.194.0/bird-linux-arm64.tar.gz"
      sha256 "bc40b59af7c15d2d97a4425207fe832fc2f6426d705c1ac47c1b76ec178cdc75"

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
