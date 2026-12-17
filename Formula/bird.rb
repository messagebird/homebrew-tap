# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.213.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.213.0/bird-darwin-amd64.tar.gz"
      sha256 "e5247e9ce243ee13382d979288a8cd71f3b68160b4b21046a44d82824b117148"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.213.0/bird-darwin-arm64.tar.gz"
      sha256 "0f26a451b7dc4782de9551ad34ecbfed72357e3c52a3158b48aa294ba3338cbd"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.213.0/bird-linux-amd64.tar.gz"
      sha256 "ca9c015ed604b7e703e91bf83ffd5ce538224dd0005f081b5f1ff4bedc5adcdc"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.213.0/bird-linux-arm64.tar.gz"
      sha256 "068ec53458a7f7f18f02e58e91df1f7742da92818aa43fb41922813293e88c0c"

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
