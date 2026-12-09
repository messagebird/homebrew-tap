# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.205.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.205.0/bird-darwin-amd64.tar.gz"
      sha256 "ccf8d83146ae6aa0e799204875241af1c2fd3dfc75d45f355c3868fb401a3a87"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.205.0/bird-darwin-arm64.tar.gz"
      sha256 "4e8b63cf77ec4d94ccb47c5cbfca3013d136d19cb5a996df9d0bdac63e7c8dce"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.205.0/bird-linux-amd64.tar.gz"
      sha256 "da248e27f1921ea333fb79be8bfd0e99715f7e8d078b374bdbd368de191e4255"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.205.0/bird-linux-arm64.tar.gz"
      sha256 "2ca92077745539610c8b4073774003fb7a5a219fc61a77481467c8bdfe2900c6"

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
