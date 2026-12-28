# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.222.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.222.0/bird-darwin-amd64.tar.gz"
      sha256 "7fbd50e392c1885475862f37090692e337a5cabc3e9b4daf92d5a2a6bea7a4fb"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.222.0/bird-darwin-arm64.tar.gz"
      sha256 "6284c0883a6501a6a33e56d411d0499debe3df04942f32ac236f61215d064252"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.222.0/bird-linux-amd64.tar.gz"
      sha256 "7e12870cd8c55c14d83f22388022bf86c6686d28a218145101552e10dcd0cb18"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.222.0/bird-linux-arm64.tar.gz"
      sha256 "924f0dfa2f00cbd4889082a1cea49df692d8bc3ebae9f34747a8732e77496a33"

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
