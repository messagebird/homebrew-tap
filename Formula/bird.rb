# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.202.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.202.1/bird-darwin-amd64.tar.gz"
      sha256 "9f98c38bd53388fe174b6b4979b6e7c1f1f5a8bd8634da9aba4612cef763549b"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.202.1/bird-darwin-arm64.tar.gz"
      sha256 "addac0698445d638b5e44131995c7505b2d5833e580e88a22d291370eab6af25"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.202.1/bird-linux-amd64.tar.gz"
      sha256 "6e117402594ceb3e8bfe39cbde2e9227c043ac36d5e6f5e89519d5584d5c9c7f"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.202.1/bird-linux-arm64.tar.gz"
      sha256 "76d9f59c947f38beca13a52c68cccaa3c84a2a8a80059497829b0a8c79ab7101"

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
