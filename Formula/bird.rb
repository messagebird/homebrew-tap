# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.200.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.200.0/bird-darwin-amd64.tar.gz"
      sha256 "0467a8759d4100992986dbfc84cc65cbade71896c78b2e1077689587c361fe87"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.200.0/bird-darwin-arm64.tar.gz"
      sha256 "ae73dd16a7aae607da8faf0a06c25107e5e817cbbfe18dd97b5e00c8cb202fa9"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.200.0/bird-linux-amd64.tar.gz"
      sha256 "22524aa3eec57639e96ba3467b1783c3b4372c5391d31348e9b805119f7205dd"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.200.0/bird-linux-arm64.tar.gz"
      sha256 "4fb1bb271f576546f5a5a654b7146d602b529b7150a670159eeefea21a495ac1"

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
