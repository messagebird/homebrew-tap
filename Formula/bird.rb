# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.191.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.191.0/bird-darwin-amd64.tar.gz"
      sha256 "621f7582cbac99350ab96426b4b89b3e9cf59bcb0b54685a8eefbb722645503c"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.191.0/bird-darwin-arm64.tar.gz"
      sha256 "94c9f462f6e9998de88c4a3316a98b481f47b1e4ed6d9bbc4137954a67fcdc11"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.0/bird-linux-amd64.tar.gz"
      sha256 "f7d560c02fb95cb6eb904d7373ee0a196253813448c86186fd4b11be4849b789"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.0/bird-linux-arm64.tar.gz"
      sha256 "0111d320510fbb407d269eb040e9833c6c62f0787e250ab265a811161174bef4"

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
