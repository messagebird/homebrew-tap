# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.212.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.212.0/bird-darwin-amd64.tar.gz"
      sha256 "25881c52b65483eacbca8d743d8dcc775c4c020436236a59c85c09e286d80584"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.212.0/bird-darwin-arm64.tar.gz"
      sha256 "06290eec36e44523b3d66b60dc8b6b071e97687bcee5abe4e6beabbf346d65c2"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.212.0/bird-linux-amd64.tar.gz"
      sha256 "cc823cf4d1df553c4650f5909ee5ee80257c0d9e11f0071df853d991a24e54dd"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.212.0/bird-linux-arm64.tar.gz"
      sha256 "3d4bc263cac499449d18830108bbe7f83c72a9c7f7ec532511fdfdb50ea6368c"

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
