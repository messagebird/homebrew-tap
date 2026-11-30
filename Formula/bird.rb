# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.189.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.189.0/bird-darwin-amd64.tar.gz"
      sha256 "aead929821a964d34f20ce953c46f803fe68b72cef151b23ff9496d138664e00"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.189.0/bird-darwin-arm64.tar.gz"
      sha256 "f9b1563ec85a0b5378fcc078fd5a8a02cf6120f210c16980cb1dada3fc39f9f5"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.189.0/bird-linux-amd64.tar.gz"
      sha256 "83f83b713c19b324e3a7c8c3813c6a550bbd0aeb43fa93c690379b412a5536c4"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.189.0/bird-linux-arm64.tar.gz"
      sha256 "609da9fcdf96e15f4b92c4e253aa277f28e6cf03d83d08a461f55bbf1c0ff3d8"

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
