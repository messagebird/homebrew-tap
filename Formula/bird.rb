# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.218.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.218.0/bird-darwin-amd64.tar.gz"
      sha256 "6363d6efa532c870598391986ada933a321d421afdacb98f984989dc7da96b29"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.218.0/bird-darwin-arm64.tar.gz"
      sha256 "b697ce691a4c290930c8944843fd22bd945dbaf998a25afd7a1cf01c697bf5e0"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.218.0/bird-linux-amd64.tar.gz"
      sha256 "0c3082fc9827cfe851360ab3333da225f01c1bbd1bae08af6bd8b4df21066a7f"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.218.0/bird-linux-arm64.tar.gz"
      sha256 "542c9534d466bb7e57a93389fc96b146e279fa4aadaec3b433bc7eb6d737b71a"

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
