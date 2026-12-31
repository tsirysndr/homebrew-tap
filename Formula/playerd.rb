class Playerd < Formula
  desc "Headless Rocksky player, driven from the web and desktop miniplayers"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.5.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^playerd[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cc14d502aef54fe8532044e9269f1d3bfa3617bc1d6ba0ef76d71a7874e4b89f"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f7366f49ce593cbc0b64687824534f377fb994173a54eefc034f8db72a42b2bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37e478c72776d043775529549b3db950daf0c3fb799ac5a9834d611783a244df"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "702beaa988f4862ef331691c933e1b32bcaae64d6f3e9218e617f6f2425aa75b"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
