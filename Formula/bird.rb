# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.214.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.214.0/bird-darwin-amd64.tar.gz"
      sha256 "263db90523f459e1bc025d3498a4acb285e6d7ca756ea405b5152e2b40ece177"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.214.0/bird-darwin-arm64.tar.gz"
      sha256 "6495ed9171dabaf517927fc57ea6317fa9dc5e15f4ffd5ca27bf5f32f2a7c374"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.214.0/bird-linux-amd64.tar.gz"
      sha256 "971dd26ae5e23c67d64b3d0ef18d9d4824b3fa81b44e79413031fcda7e402329"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.214.0/bird-linux-arm64.tar.gz"
      sha256 "b995a32338b98f9d656635bb117c584a23cb2f1ffdf9e9838a19ed65bbff95c9"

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
