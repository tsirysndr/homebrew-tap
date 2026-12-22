class Rbd < Formula
  desc "Remote block device over TCP or QUIC, served from raw images, S3/R2 buckets or PostgreSQL"
  homepage "https://github.com/tsirysndr/rbd"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "281cd6bf622dfe5bd00ff95d94f7051d2d20a3cf396c1b441f652728512a9fdf"
    end

    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c96d3f985049c69fabf8ade1f1925323781e6a5db86bb188e69d6d46e2e6dcb8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53cf73c451c7464098648faecc86264c9d0f0c0dd2128b58f2925378d393188d"
    end

    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea2b462c3da23b8432d9474cdd4ca916cfe6207b9ca40493b433351d0b025d41"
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
