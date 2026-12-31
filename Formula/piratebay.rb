class Piratebay < Formula
  desc "A command-line tool written in Rust to search and download for torrents on piratebay"
  homepage "https://github.com/tsirysndr/piratebay"
  url "https://github.com/tsirysndr/piratebay/releases/download/v0.5.1/piratebay_v0.5.1_aarch64-apple-darwin.tar.gz"
  sha256 "788d7d43399e8be75ff5458ac8cdfa8acd146fed97fbb51b1927d623e77c961f"
  version "0.5.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/piratebay/releases/download/v0.5.1/piratebay_v0.5.1_x86_64-apple-darwin.tar.gz"
    sha256 "3b81c9fdd5c9fe3fc56c8713f913774e50dcf63881f27e935e70eaf2c8633557"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/tsirysndr/piratebay/releases/download/v0.5.1/piratebay_v0.5.1_aarch64-apple-darwin.tar.gz"
    sha256 "788d7d43399e8be75ff5458ac8cdfa8acd146fed97fbb51b1927d623e77c961f"
  end
  
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/piratebay/releases/download/v0.5.1/piratebay_v0.5.1_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b1f98f38e670ee7db6a86234b802d8a6c41d95617afbb4bb3d7f8028f603a9c2"
  end

  def install
    bin.install "piratebay"
  end
end
