# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.216.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.216.0/bird-darwin-amd64.tar.gz"
      sha256 "4a2afb66fac085371b70eab8bb9bcd2d27ae4376b3d11a6026beca8e71b0b6c4"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.216.0/bird-darwin-arm64.tar.gz"
      sha256 "fb9a8883b1ff53ef25264e955fa7f632c80f64a5b484d92296c598d0e9f45d61"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.216.0/bird-linux-amd64.tar.gz"
      sha256 "b7876a3fdb9ae0c3e20b1b3bff8dded949a24f251140bc40b036373771106925"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.216.0/bird-linux-arm64.tar.gz"
      sha256 "c83cb2babed0f2817d5b0ecccd3a9c3ebb9009b879ad993b7e7383f1712bf6c0"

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
