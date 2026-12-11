# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.208.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.208.0/bird-darwin-amd64.tar.gz"
      sha256 "f2058e17b14431a2d575c211090ca55bc8d036ffaaa2a4baa94dfed7e38dbbe6"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.208.0/bird-darwin-arm64.tar.gz"
      sha256 "ea64266070bd870974d77bc3d02adbb940b729e41cce0d57803c1210d1503072"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.208.0/bird-linux-amd64.tar.gz"
      sha256 "445c64819223ed3b2b067c019e2a6c3015a1060f34511afdc26366e485edf9c9"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.208.0/bird-linux-arm64.tar.gz"
      sha256 "868655194bab5cd7a9e728d435f627cecc181a23b9fc657b2e11481e8fdd37e0"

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
