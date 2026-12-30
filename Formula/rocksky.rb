class Rocksky < Formula
  desc "Command-line music player and scrobbling client for Rocksky"
  homepage "https://github.com/tsirysndr/rocksky"
  version "0.11.7"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^rocksky-cli[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/rocksky-cli-v#{version}/rocksky-darwin-aarch64",
          using: :nounzip
      sha256 "cb06bf60a41ad074bae84c1e30b612575bd300603f2ac8f0284570ce38bcb96d"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/tsirysndr/rocksky/releases/download/rocksky-cli-v#{version}/rocksky-linux-x86_64",
          using: :nounzip
      sha256 "27adda4c41ea41de40d9238f8b7b5d0fba9cb7c7e5a9fa525c2fc295cf7cfb5f"
    end

    on_arm do
      url "https://github.com/tsirysndr/rocksky/releases/download/rocksky-cli-v#{version}/rocksky-linux-aarch64",
          using: :nounzip
      sha256 "b099c190d7122a074a5ffdd86a45cb330bd47a6489eefb209c59a696588a1560"
    end
  end

  def install
    bin.install Dir["rocksky-*"].first => "rocksky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocksky --version")
    assert_match "scrobble", shell_output("#{bin}/rocksky --help")
  end
end
