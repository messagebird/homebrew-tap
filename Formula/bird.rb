# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.191.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.191.1/bird-darwin-amd64.tar.gz"
      sha256 "30f584554358a922696387d568cde7f0bdaf9f258a67511fee1c8f91442f94fc"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.191.1/bird-darwin-arm64.tar.gz"
      sha256 "c7142a4a52af0a14e0cb55adc31d2e41d9b2f7b21559bf78bda65374afb6b50b"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.1/bird-linux-amd64.tar.gz"
      sha256 "b1dbd0f65b1fd4c72636293510bc6b8a03243890e198ad029e3d1fbe79ea0f3e"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.191.1/bird-linux-arm64.tar.gz"
      sha256 "68858fe2db3d42a8f1137b32090cddb7bf076caacc6565c17ca82ca65e621388"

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
