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
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fa38ad6df15339e1ade245328c99b4a7668b85b1f7181273d5f05e3513831c73"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "57724e300a3a8af5cc8ccd0ef28f65e10a0b3fed986a288d3d837971013b6ce9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd8883c5000d776c9c22bf248a6682e6df285f0b45fd6f42af20d5605a61a145"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0223239444de227c052107029a1ab748cebc237b1076ce6e4e61eb21456331aa"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
