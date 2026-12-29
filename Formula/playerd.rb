class Playerd < Formula
  desc "Headless Rocksky player, driven from the web and desktop miniplayers"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.4.9"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^playerd[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1180a902eac5a8730fe425bf497429097e3eb3ca74f5968d30a8e83513a7f83a"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f046eb37f4e6beb6a8afb611930590b326720b0403ebd1bfdc7b92e19e18ee50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7fbd2406242d40f25cf6df2873d09e77c78f4ecdbf50f18034324426d86d27c"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be315c64f307be357812e4e2d98988574302e742ade7a9f6ecb84eb30de0b9cf"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
