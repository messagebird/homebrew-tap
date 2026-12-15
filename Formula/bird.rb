# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.211.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.211.0/bird-darwin-amd64.tar.gz"
      sha256 "d2e299448be3ba42e0ba177fed84be740b5c4bcb61d1f92ca99ce4dce6290323"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.211.0/bird-darwin-arm64.tar.gz"
      sha256 "7d54476ebbddd66ebdf4621faa933878576c3216259abbc7a6f8d24bd7c58b6b"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.211.0/bird-linux-amd64.tar.gz"
      sha256 "c203ab715861f8d79f3af36bcafa897fc6fe53251f760e84cf51962b2a168148"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.211.0/bird-linux-arm64.tar.gz"
      sha256 "b5094af749ef7f75fb5c34e2fe1143ca866fb1b562b6b2920aa8fea0d5d56a0b"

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
