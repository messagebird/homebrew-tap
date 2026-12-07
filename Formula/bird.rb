# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.198.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.198.0/bird-darwin-amd64.tar.gz"
      sha256 "8009ae48e58d943dd4eb9223b8349e10c4bd934ab9ca1f99913eba99f5ee72d1"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.198.0/bird-darwin-arm64.tar.gz"
      sha256 "8027ec45ec4e014b582b62ebbea54b765019b8c2b698cefab1d862690e87e4f5"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.198.0/bird-linux-amd64.tar.gz"
      sha256 "dff31813cec9edf9fa2d62376513aa44a954890462df850e7bea49f4f7ead5ae"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.198.0/bird-linux-arm64.tar.gz"
      sha256 "bdfb5aea9517a3d9310aabe9559d276215fcac2506b9b6a0c7f6846b4995fa0f"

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
