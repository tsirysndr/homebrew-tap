class Tunein < Formula
  desc "Browse and listen to thousands of radio stations across the globe right from your terminal"
  homepage "https://github.com/tsirysndr/tunein-cli"
  url "https://github.com/tsirysndr/tunein-cli/releases/download/v0.7.2/tunein_v0.7.2_aarch64-apple-darwin.tar.gz"
  sha256 "1a6286c024557e03ff4c67712c65622085c9aa695fcaa56d2e78e7e1e0d30c9b"
  version "0.7.2"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/tunein-cli/releases/download/v0.7.2/tunein_v0.7.2_x86_64-apple-darwin.tar.gz"
    sha256 "ac535554e473ba4a585fbfe7db1c505047b856ce639b0b927a91a9aad35135ea"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/tsirysndr/tunein-cli/releases/download/v0.7.2/tunein_v0.7.2_aarch64-apple-darwin.tar.gz"
    sha256 "1a6286c024557e03ff4c67712c65622085c9aa695fcaa56d2e78e7e1e0d30c9b"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/tsirysndr/tunein-cli/releases/download/v0.7.2/tunein_v0.7.2_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d1b00b5d0a68a54ed467da1851a0da9c643d6f7d2b7fccbde639b7b2739a3757"
  end

  def install
    bin.install "tunein"
  end
end
