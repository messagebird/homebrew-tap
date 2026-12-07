# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.199.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.199.0/bird-darwin-amd64.tar.gz"
      sha256 "62438aec77720cb71795af0a2b55c837cf85208c9aee794857c285cf03d5efe3"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.199.0/bird-darwin-arm64.tar.gz"
      sha256 "77fda53ca2483000638486c717834f59a52482b5b220cc0c12b6788eac3cb1b5"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.199.0/bird-linux-amd64.tar.gz"
      sha256 "f19402f54233d3b182037396d138d7dc43a482d4ad05c4e68439d93d03f839dd"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.199.0/bird-linux-arm64.tar.gz"
      sha256 "cd2a065313ced1660e2fafa06e8485430aab9e66ad90b3ddf967c5df428ddb45"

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
