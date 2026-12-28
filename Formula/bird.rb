# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.223.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.223.0/bird-darwin-amd64.tar.gz"
      sha256 "a7c530e42f9c8f72de33e24b97380407a38a81c1299867a920e3e06adae06949"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.223.0/bird-darwin-arm64.tar.gz"
      sha256 "4cc657e98d1a0921951a0d36c5513259132a9c85a4af0ef89471dcfc1bc6510b"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.223.0/bird-linux-amd64.tar.gz"
      sha256 "a9eeb76e3959d80cab5888379214db38ce705c7c1207183261fb0977f7169c65"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.223.0/bird-linux-arm64.tar.gz"
      sha256 "f2446564258aa695cb209cf1c96d3380b13ffaf30478c0180b3f1c95234bbe96"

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
