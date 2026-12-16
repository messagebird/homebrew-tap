# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.212.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.212.1/bird-darwin-amd64.tar.gz"
      sha256 "620a5a7c02966e3bdf04aee5b8d43135b8219f8cb7d4c7b5f68164f0b0a78fbe"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.212.1/bird-darwin-arm64.tar.gz"
      sha256 "480faf13b2736af6ab70e9e3174104057d01f74416a126a36eec0fdcd415b3b2"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.212.1/bird-linux-amd64.tar.gz"
      sha256 "6ed42f2b1d57b88bd5b5d153381c73f089ac189e80f297a70215c1235bb7a9d0"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.212.1/bird-linux-arm64.tar.gz"
      sha256 "665e3794a1f5f7efab0223caf564f7f480dec6ab4e34688dc73d09b5a258888f"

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
