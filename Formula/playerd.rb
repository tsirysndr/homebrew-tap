class Playerd < Formula
  desc "Headless Rocksky player, driven from the web and desktop miniplayers"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.4.6"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^playerd[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d1a8307cfdcaeca35e2e8c8de633b7b398e5aeea724e4af53a3f565e5e9a007a"
    end

    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1cd08fc7ea25770aa0309c17ee66ff198a7ee75c1aba097820bd3218e7119b6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64f46cdc38b06cc5c0f4fe2e9f9142bb7ad09a8f05c0365c5cd376be79d58178"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/playerd-v#{version}/playerd-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "684609db1fc45b46b9a2a452a2614de60c3392e4acc4ba07ecbdb4629c44f72d"
    end
  end

  def install
    bin.install "playerd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playerd --version")
  end
end
