# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.225.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.225.0/bird-darwin-amd64.tar.gz"
      sha256 "a5899acd3adb9e1da40cb8465486af4aca8db5f56acd23e3f4aa3d4a51328772"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.225.0/bird-darwin-arm64.tar.gz"
      sha256 "b5223f7e406f1300c4dc0d15834efd88950e44bac76ea3e8042bd6d18093ab6a"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.225.0/bird-linux-amd64.tar.gz"
      sha256 "8bba673abb2743580d287ee4c418d47c05ab376b9e3724718369217468c1a195"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.225.0/bird-linux-arm64.tar.gz"
      sha256 "3c93c6dd44e2ba9c78b3b939d91f90e497dbda6fce5bfa9fadeaf28cadc67f90"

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
