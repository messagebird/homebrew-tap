# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.190.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.190.0/bird-darwin-amd64.tar.gz"
      sha256 "daff7af00bc0b5b792a23106fe783f4b125aabe2be08101bedc45746fe88f951"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.190.0/bird-darwin-arm64.tar.gz"
      sha256 "0e30b29f70aeb9776743dd6f2191f9b135c1c947cc42b1093b77a8daf2464705"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.190.0/bird-linux-amd64.tar.gz"
      sha256 "8df2c838c978350f3c5973e04e678f30d157672a4151704abd8e618d06d14e31"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.190.0/bird-linux-arm64.tar.gz"
      sha256 "726d3ff21e8bd4d1ae4c4dc37cdfe72d0cf2d76fcb8e9d796867f4ee25fb5247"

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
