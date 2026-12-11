# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.207.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.207.0/bird-darwin-amd64.tar.gz"
      sha256 "ce0afd5e7b46e69f057c75b3e7ea64f7f3d9f102b5aed6d7a6bd894d626399f9"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.207.0/bird-darwin-arm64.tar.gz"
      sha256 "f639a2dc61ffc2ec0cb987b35c5880f57a5f7005de33cdfcdb7519ced4970872"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.207.0/bird-linux-amd64.tar.gz"
      sha256 "c923b4cda44e48e2f642a92ff378162c932aced4d8d004f6fb7fc92310516466"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.207.0/bird-linux-arm64.tar.gz"
      sha256 "4c057392720752f7bac82e1dcbaf6a2795f725bb0c5feb685cfb45a99837e6fc"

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
