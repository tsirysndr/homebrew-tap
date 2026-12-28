class Playerd < Formula
  desc "Headless Rocksky player, driven from the web and desktop miniplayers"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.4.8"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^playerd[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-#{version}/playerd-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7e98bcde43c29555f560388ebdb785a11ce318c786ef60f58d9ed44925c38d95"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-#{version}/playerd-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "58a0907176373c52cda8641728acb4e7e1ecd1a32c39918fbf59b3c61265dbc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-#{version}/playerd-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cda3e1c042f9ce1c88f69e5c4af29493f873be30a68555d6caf6fa68ab1cb2a"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-#{version}/playerd-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3c21e4789c50fcbbb119f96dde0216fdd2bdc8bee779dcf30746a8c65eb2c96"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
