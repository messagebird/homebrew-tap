# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.193.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.193.0/bird-darwin-amd64.tar.gz"
      sha256 "350787e8e6242f2b0eda1fa5d419421d9ff18515a20bab4f73b5ea71d6ce6c83"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.193.0/bird-darwin-arm64.tar.gz"
      sha256 "cd4e9a3e3dc53d36e205076bfbfcc225ddb53cee528575888f0e9ae435ec8b45"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.193.0/bird-linux-amd64.tar.gz"
      sha256 "05af18b54d5a7b814cdbee9f550d2b45066d68fc75cbbfc2095b37a52b0d6c2b"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.193.0/bird-linux-arm64.tar.gz"
      sha256 "3e18ea5c0a368473af3f44d517cf661ed89548c1d321cfc5e6c77e3a98a06f64"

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
