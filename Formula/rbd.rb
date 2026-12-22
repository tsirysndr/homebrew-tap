class Rbd < Formula
  desc "Remote block device over TCP or QUIC, served from raw images, S3/R2 buckets or PostgreSQL"
  homepage "https://github.com/tsirysndr/rbd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "167ac43a12626c916f646761d585c3e9093cc115797032f838ece80075150751"
    end

    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e1935138fa844013b0abe8337d7e474ba3f7e01d987f0af8c86f5b6c489b1258"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed73860d3911201d47934ca5dbcf47fe17788d9a2cbc5acd0e3767759be194e7"
    end

    on_arm do
      url "https://github.com/tsirysndr/rbd/releases/download/v#{version}/rbd-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d0a8d15c181c28f91fb6bd28cad8fc5322049a87d5cc221af42ade3b0fc99e1"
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
