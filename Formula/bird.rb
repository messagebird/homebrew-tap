# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.188.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.188.0/bird-darwin-amd64.tar.gz"
      sha256 "91c01f1193e53af3caf9025b792d785c0ceba61a5f7b39c172af94fe5aac5fa5"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.188.0/bird-darwin-arm64.tar.gz"
      sha256 "2dd4856392ac9e4fd5f8d0defbd0d93e28912534c1b8a20f863c58db827d8716"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.188.0/bird-linux-amd64.tar.gz"
      sha256 "cd058f6206d6d0db8f78ab0907a40c73bc035f44a6af3466ff1623a3e5f18b1a"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.188.0/bird-linux-arm64.tar.gz"
      sha256 "472239f5713dccea571d909548411a88eb64404952d0c0d2fbd923c4b4d250c1"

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
