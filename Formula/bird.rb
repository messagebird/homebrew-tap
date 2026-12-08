# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.203.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.203.0/bird-darwin-amd64.tar.gz"
      sha256 "04ad03d6b799af2c5408c0d7335043c5dde0ca819dc1445d0215947b89fffe48"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.203.0/bird-darwin-arm64.tar.gz"
      sha256 "48d853450a016e4e729a02fa4a7e1f6916a0d77e75b88b09956fcaad7f80d6a1"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.203.0/bird-linux-amd64.tar.gz"
      sha256 "79e0caa22c525746cd8d28f904bfd37c077e2a3a5332eb98124f086b943f0922"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.203.0/bird-linux-arm64.tar.gz"
      sha256 "9f44a2e57736a12ddba7a70b3fad2bfb2d4a6bf8f438a434140d66e234db7d7f"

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
