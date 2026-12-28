# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.221.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.221.0/bird-darwin-amd64.tar.gz"
      sha256 "b8639075801c4824e683f71027f1b5a4d5cd25a3def6a633fa60fff989314253"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.221.0/bird-darwin-arm64.tar.gz"
      sha256 "62d3ed7a3e9702da3c00873e2c9f09315bb6d057e477bf31867272ae328b5e1d"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.221.0/bird-linux-amd64.tar.gz"
      sha256 "3f9b2da3b072c0a40d62bd298893ecb7e6d1fdbf2e6a7dd5bf781ca295afd4cb"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.221.0/bird-linux-arm64.tar.gz"
      sha256 "094ee015722dfc806c7c5044319b9c522eb202f32a1d0bfdd4993453f4216978"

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
