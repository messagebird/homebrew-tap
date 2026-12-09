# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.204.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.204.0/bird-darwin-amd64.tar.gz"
      sha256 "08b3b5e05d6fdfd7f08cfb7c9b3fd3c17786dd7981510af51cea5383591dd869"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.204.0/bird-darwin-arm64.tar.gz"
      sha256 "8af130cf6c0ec0f7ed4bc3eb17088f1686baac1e39fedd808c8a88227b409efa"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.204.0/bird-linux-amd64.tar.gz"
      sha256 "7c484de0f0982d232a05a2eda21e570e6be4320ff0b8f3315e16812c620fe031"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.204.0/bird-linux-arm64.tar.gz"
      sha256 "ed34fe31a7ac146797338246eeac2728ab473ff5af59a647e0f3ec4aa241433e"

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
