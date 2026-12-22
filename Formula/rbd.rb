class Rbd < Formula
  desc "Remote block device over TCP or QUIC, served from raw images, S3/R2 buckets or PostgreSQL"
  homepage "https://github.com/tsirysndr/rbd"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2a1a18394c994c2d7d24f2021e86e6a6af5dfc7ae565acd1ff5133fec081e900"
    end

    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b1a5d784b24b4d30f58916281676f2c7427e99e974ffca6f4f6f038e88e8182a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b724a4e9b2e64a928983d50997d2ae7cb4734c9c95b41f5fbfb938673911ab9c"
    end

    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa14eccca6d3a146587ead830e1bc6c5dd0dcd4657366df0bb3170cae589bcda"
    end
  end

  def install
    bin.install "rbd"
    bin.install "rbd-wt"
  end

  test do
    assert_match "rbd", shell_output("#{bin}/rbd --help")
    assert_match "bridge", shell_output("#{bin}/rbd-wt --help")
  end
end
