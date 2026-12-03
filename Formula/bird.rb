# typed: false
# frozen_string_literal: true

# Generated on release from the built artifacts; do not edit.
class Bird < Formula
  desc "Operate the Bird platform from a shell, script, or AI agent"
  homepage "https://bird.com/cli"
  version "0.195.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://cli.bird.com/releases/v0.195.0/bird-darwin-amd64.tar.gz"
      sha256 "b7796e3c06f015db003ac70ce39db2d243ccfe7bee5dfe0f24f349f2646929f4"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm?
      url "https://cli.bird.com/releases/v0.195.0/bird-darwin-arm64.tar.gz"
      sha256 "384698c53dccef030730e2059dcf89ccf2fe2901cd7d5ad5bf4e2a360020f031"

      define_method(:install) do
        bin.install "bird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.195.0/bird-linux-amd64.tar.gz"
      sha256 "571c684528de71c718cafe259fea87baee6d2998f187fcee7e7c82af7c9d71eb"

      define_method(:install) do
        bin.install "bird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://cli.bird.com/releases/v0.195.0/bird-linux-arm64.tar.gz"
      sha256 "2b922d7a9ac61697b8af61eff407db965ee210e5197a5089d16a1105c2ca8d8b"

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
