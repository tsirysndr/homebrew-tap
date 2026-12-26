class Playerd < Formula
  desc "Rocksky remote player daemon: a headless music player controlled from the web and desktop miniplayers"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.4.5"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^playerd[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d5f54d8298c93ac02c9cf37e967c6afb3fbe772fa0721a35733278de56b76487"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c07b09b9c8be53d51315f64add9558d503540536262366f6c170ba82415063b6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d552a48794f72c6426d167928f71b1dc20a90af8726e95586a2833d28ba44798"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0cd9f5f48d979ce9d0ce4a3a4249512f56c1fa05128402429b802a794cfebf7c"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
