# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.219.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.219.0/bird-darwin-amd64.tar.gz"
      sha256 "9d4899aa99479caf072bb31a0273741bf1e8467562038146f673a17bd56bc568"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.219.0/bird-darwin-arm64.tar.gz"
      sha256 "addca024be53fd1d778011af68bdfef2eb6db2a2612e53ce12e461abd28c60e1"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.219.0/bird-linux-amd64.tar.gz"
      sha256 "7bb881e31d249e15f7517c332ab8fc02e8d8d0c94ff5ec06e271184d98f0ce03"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.219.0/bird-linux-arm64.tar.gz"
      sha256 "7f57dc517ee768faf420af57cdbdf70a721f98b64fcd308f66ab397a71e0a794"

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
