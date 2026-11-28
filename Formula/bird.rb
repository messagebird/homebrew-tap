# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.187.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.187.1/bird-darwin-amd64.tar.gz"
      sha256 "90ff2aed5e001342fcfd061fcd67f40340e980e424581cb7d34c0ab9330630b5"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.187.1/bird-darwin-arm64.tar.gz"
      sha256 "360b8e75ec7465220955f868d86a4410fed55e5074fbed52a78e702904043e03"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.187.1/bird-linux-amd64.tar.gz"
      sha256 "f7fb86c0acbaa7c64b14ba972262b1066396994886dd2f67fa3c1b533196dd6f"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.187.1/bird-linux-arm64.tar.gz"
      sha256 "426cdcb8f35159bfe13afe56df7320c4d0b9663dcdccd05e590c9f24b30dd157"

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
