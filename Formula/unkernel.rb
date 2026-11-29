class Unkernel < Formula
  desc "Linux, NetBSD, FreeBSD and OpenBSD on WebAssembly, from one executable"
  homepage "https://github.com/tsirysndr/unkernel-assets"
  version "261129-c63c5ad"
  license all_of: ["MIT", "GPL-2.0-only"]

  livecheck do
    url :stable
    regex(/^v(\d{6}-[0-9a-f]+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/unkernel-assets/releases/download/v#{version}/unkernel-darwin-aarch64.tar.gz"
      sha256 "b879f8443ce20a278f910d7ff02cdf2be65fac71415793f4a6cbfa791fb4121a"
    end

    on_intel do
      url "https://github.com/tsirysndr/unkernel-assets/releases/download/v#{version}/unkernel-darwin-x86_64.tar.gz"
      sha256 "dad25e389d9620dff7f89d06e6ce33f96cd5040a5f5a60a847689afeb0724f23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/unkernel-assets/releases/download/v#{version}/unkernel-linux-x86_64.tar.gz"
      sha256 "a9b03eef5e588f694cfa5b07b8d31ce54e501ebfc075419adef8eabc4a69ddce"
    end

    on_arm do
      url "https://github.com/tsirysndr/unkernel-assets/releases/download/v#{version}/unkernel-linux-aarch64.tar.gz"
      sha256 "d129bc07677435f24424266e7d15158df6413c33e8a6e91775e0d26d1e97f47c"
    end
  end

  def install
    bin.install "unkernel"
  end

  def caveats
    <<~EOS
      unkernel boots Alpine on Linux; --distro debian, --distro none (the base
      shell), --os netbsd|freebsd|openbsd a BSD multi-user. The images are
      downloaded once into ~/.cache/unkernel. On x86_64 the executable needs
      a CPU with AVX2.
    EOS
  end

  test do
    assert_match "Usage: unkernel", shell_output("#{bin}/unkernel --help")
    assert_match "--os linux|netbsd|freebsd|openbsd", shell_output("#{bin}/unkernel --help")
  end
end
