# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.217.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.217.0/bird-darwin-amd64.tar.gz"
      sha256 "6915088cb88d12c15cced8ce58d24e25b15d4aaecc78df6afec22563c8d28814"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.217.0/bird-darwin-arm64.tar.gz"
      sha256 "99a7d24a69ec93476e520ea5a1411c1c64b607a46b23c148cb8f2541315fa944"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.217.0/bird-linux-amd64.tar.gz"
      sha256 "31f6b35ed47a68b61bf860967059a29c60a47066d71032d46137473fb51c9ca4"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.217.0/bird-linux-arm64.tar.gz"
      sha256 "1a47895d8956da3afb3c63008b89eeca6ff2c6de31f898e039ce9155a37b0c85"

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
