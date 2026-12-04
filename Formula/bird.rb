# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.197.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.197.0/bird-darwin-amd64.tar.gz"
      sha256 "2fe43747904d7f7fb7892ec6dd0236616269c6e9a4b68f415af71f8fb8bc7785"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.197.0/bird-darwin-arm64.tar.gz"
      sha256 "f201b7fb42870df3aaec8754fad0f801a81db88614430332d8001fea0f5edfbb"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.197.0/bird-linux-amd64.tar.gz"
      sha256 "eb56eab66757f003566abd94d830c0377614b02922df5f6d71d4c6528ed0a9d9"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.197.0/bird-linux-arm64.tar.gz"
      sha256 "ed228918a73047ecfa883618200be1fb64b5e1736435ad6fe636f347259da5c0"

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
