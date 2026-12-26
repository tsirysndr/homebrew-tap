class Musicplayer < Formula
  desc "An extensible music server written in Rust"
  homepage "https://github.com/tsirysndr/music-player"
  url "https://github.com/tsirysndr/music-player/releases/download/v0.4.8/music-player_v0.4.8_aarch64-apple-darwin.tar.gz"
  sha256 "6d30bdf8f8c0e1c7d713999a8c7367a4fcf1dc8738c5d42905c622e7412e295e"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/music-player/releases/download/v0.4.8/music-player_v0.4.8_x86_64-apple-darwin.tar.gz"
    sha256 "0eb3bcb49275a983830221eb5e93f7d9bb22d5c53ed7ff5010a467320e44c82a"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/tsirysndr/music-player/releases/download/v0.4.8/music-player_v0.4.8_aarch64-apple-darwin.tar.gz"
    sha256 "6d30bdf8f8c0e1c7d713999a8c7367a4fcf1dc8738c5d42905c622e7412e295e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/music-player/releases/download/v0.4.8/music-player_v0.4.8_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9822dd4227bac328b5b3e4574d38ee585147281c3d44c82713c5e3aae030a305"
  end

  def install
    bin.install "music-player"
  end
end
