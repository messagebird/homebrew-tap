# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.192.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.192.0/bird-darwin-amd64.tar.gz"
      sha256 "af5085998f675e1514a553cf298a6caa3aae1deffef6ca473a428d376dbe839e"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.192.0/bird-darwin-arm64.tar.gz"
      sha256 "f49bd0d2c9d225283b68ed430940dc91883abae830b5d3622c6ab471dce1a972"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.192.0/bird-linux-amd64.tar.gz"
      sha256 "55736462db0fdd3f77448a636bbda46e2179bd23f4ca35cec8bae2a178705471"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.192.0/bird-linux-arm64.tar.gz"
      sha256 "0cd81bec29eb7dab9d25870d6f172164efd9c95dfa53ba12ccc48cb31f352d54"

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
