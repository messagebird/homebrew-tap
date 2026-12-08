# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.201.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.201.0/bird-darwin-amd64.tar.gz"
      sha256 "27bfe196629bca157998b8c7cc74e7c18938433e0035c15e2b2ed16b28364fb9"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.201.0/bird-darwin-arm64.tar.gz"
      sha256 "b63d162d38effbb6eaf0b0d0712bb0363866cd6cf7e223975fbe866033916478"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.201.0/bird-linux-amd64.tar.gz"
      sha256 "d0b67a43933dc6a6357b613d96d896462dd640703a6dba2e4ddc739c83e849f8"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.201.0/bird-linux-arm64.tar.gz"
      sha256 "7aa47b01f56da7bed1f6b732f6f59fd5469387d83162b9198d8df0850aa5735e"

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
