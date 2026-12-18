# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.215.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.215.0/bird-darwin-amd64.tar.gz"
      sha256 "21e5f1acc07199cbd3d6acce39b77b82fb87335b62c0693e1b1a66ce9a937b15"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.215.0/bird-darwin-arm64.tar.gz"
      sha256 "1f748f72627ea9fc4c340458eb4f0f623e569545240381caaec5a6989c8ebc87"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.215.0/bird-linux-amd64.tar.gz"
      sha256 "b0eb9d3029f6dd5339dc79c83a4eba029025ce06e14af3da671d44af2824a2bf"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.215.0/bird-linux-arm64.tar.gz"
      sha256 "05ecdcdce16411a6fc9fb46862d3c18143db471c20d98ef291f634d8f0b7775b"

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
