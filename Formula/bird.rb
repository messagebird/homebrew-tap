# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.210.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.210.0/bird-darwin-amd64.tar.gz"
      sha256 "c66e8f2502ab36afc5b45e8271bd6485f34381a7c09d64ed9313807b5562638c"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.210.0/bird-darwin-arm64.tar.gz"
      sha256 "78f778437171b3d8aa3d8366151814c40bda75e30cebcea924b7973befbbf7a4"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.210.0/bird-linux-amd64.tar.gz"
      sha256 "42f0b33ad2dcbfbb5e315d2fb2cba1cc9a23533b55b756cdf286d30c39d6f4d6"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.210.0/bird-linux-arm64.tar.gz"
      sha256 "6eb8c7cebeb6288342622e1ec2ba0834de5dca05c937988c8d0d49ca6d290cbe"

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
