# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.227.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.227.0/bird-darwin-amd64.tar.gz"
      sha256 "2033ffc8928063a3592f14f6424672423b0c80a9b53cfe897f7ae6a0bb23ca47"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.227.0/bird-darwin-arm64.tar.gz"
      sha256 "361ef376c3826a19da6c851ac2731f3aecb30e7b28a865194d489b659637e85d"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.227.0/bird-linux-amd64.tar.gz"
      sha256 "72c29423d256b3c88417e9342fe73787f364809593c9102828c8c87c614188c0"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.227.0/bird-linux-arm64.tar.gz"
      sha256 "aecc204178026c19c090bb3c0de2478eb2766363e49d7159ef3acddca810eccc"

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
