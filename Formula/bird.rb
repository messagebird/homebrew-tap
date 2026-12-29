# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.224.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.224.0/bird-darwin-amd64.tar.gz"
      sha256 "65c497aacbf2b01bbd40f6454e06e73f0656b3743c8078561659e8139c1f64f0"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.224.0/bird-darwin-arm64.tar.gz"
      sha256 "be27d9650e7fdbba6101dfc3a54bbc451651e6da677f372f3f8673c0d7ccb058"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.224.0/bird-linux-amd64.tar.gz"
      sha256 "44d15ff72e15510815b746c6ace18175a301e7e366bef28eb0d50a8fc1e168c6"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.224.0/bird-linux-arm64.tar.gz"
      sha256 "65b54227af27e266626116996461d55b1dd02a5e0b2b7b12ea064ca1b614bd90"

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
