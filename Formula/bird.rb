# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.206.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.206.0/bird-darwin-amd64.tar.gz"
      sha256 "dcb76dae3909acbabf202a0c91a8c804e1928466b50291804289be72e8d55d8a"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.206.0/bird-darwin-arm64.tar.gz"
      sha256 "825eea1101d851859ee1d137d37b9d5fd0b401a653e96218c0555866cb01f862"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.206.0/bird-linux-amd64.tar.gz"
      sha256 "8f1a015baf544f5d1f1352ca534e390071fa97202035620991a7e95753d57dde"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.206.0/bird-linux-arm64.tar.gz"
      sha256 "8b3979913192d28e22b38a31800a7af5e06f37fb690a3ab92fa2cf96947a85cf"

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
