# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.220.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.220.0/bird-darwin-amd64.tar.gz"
      sha256 "afa013400593e18d3728923dd98cccafc82cc7b90af9a194e97269463ae7378d"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.220.0/bird-darwin-arm64.tar.gz"
      sha256 "56cce94a3daa442f730013269208ff2557f27538769ecbee3a7343b7c9a6b67b"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.220.0/bird-linux-amd64.tar.gz"
      sha256 "d23cb68e1124a33b9ebdc0f84f6f304798b2aa7610064ba2ea0c14363550eca3"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.220.0/bird-linux-arm64.tar.gz"
      sha256 "6c3dcf244d7e30f7b5061d76c694063c6df24caf685c1f91ac983dfb94243d26"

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
