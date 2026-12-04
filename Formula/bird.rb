# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.196.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.196.0/bird-darwin-amd64.tar.gz"
      sha256 "72256c4d9a1f1841411acb432d2b3887daac93a789b80e88c2df44ce1ac69463"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.196.0/bird-darwin-arm64.tar.gz"
      sha256 "c5c8f0e71f0f12c79a8c5068b1c4e457086338ba9e7b4033ff5c515bd19ecbb5"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.196.0/bird-linux-amd64.tar.gz"
      sha256 "8444062bf09bbc2fe5859836271843e478761362d1dc69501a40d80e8c2086ec"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.196.0/bird-linux-arm64.tar.gz"
      sha256 "86622d0efef0e09b087e65d73dc661791989a0ec991257a6d53056b5f6fcb2e6"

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
