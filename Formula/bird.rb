# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.226.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.226.0/bird-darwin-amd64.tar.gz"
      sha256 "d5f9597c38737b15c07a1c512621bc7bab01312975f9d6322aa4aa834922409a"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.226.0/bird-darwin-arm64.tar.gz"
      sha256 "93d311ab78f6ece35fd340c023c885cece1ddf1ddd7a82b0f0a52247917a8689"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.226.0/bird-linux-amd64.tar.gz"
      sha256 "168144ae1a083d529273ef3062216df7fa1a7636835c3d5c38d1af8a7801f4d7"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.226.0/bird-linux-arm64.tar.gz"
      sha256 "102684047a43312341303f2ff7521bcafbc5b49636438613579a27ec505f583c"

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
