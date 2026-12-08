# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.202.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.202.0/bird-darwin-amd64.tar.gz"
      sha256 "54c1a30aab5e90d0c6771c4668bd09ff22a125b8d65876fe169bd940af82b4de"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.202.0/bird-darwin-arm64.tar.gz"
      sha256 "47c1c4051867b4b868ad7bc5164679d339152bce1291695f344ddd1254c3e4ec"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.202.0/bird-linux-amd64.tar.gz"
      sha256 "86cbeb5b1d7bd751c83149e9114b19a38e601560b6b0b8f9245a936a6cd2ab7a"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.202.0/bird-linux-arm64.tar.gz"
      sha256 "8dbcbbcbacbe0613b74f3f38bfa43d684ad0a3bf096c56f55f2a050c6063c2f0"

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
