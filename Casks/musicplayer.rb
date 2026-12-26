cask "musicplayer" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.8"
  sha256 arm:   "a5cb1b09c831630d4ff873841ad383e18e4bcbd94c08eb21f9a1f8b46989688d",
         intel: "5d728244396eb0bc9c61fa76ec2bf65e24428ac6a2f18517f3c1f377565bad95"

  url "https://github.com/tsirysndr/music-player/releases/download/v#{version}/music-player-desktop_v#{version}_#{arch}-apple-darwin.tar.gz"
  name "musicplayer"
  desc "Desktop app for playing and streaming your local music library"
  homepage "https://github.com/tsirysndr/music-player"

  depends_on macos: :big_sur

  app "macos/Music Player.app"

  # The app is ad-hoc signed, not notarized, so Gatekeeper refuses to launch it
  # while the download carries a quarantine flag. Strip it on install rather
  # than making every user reach for `xattr` or right-click → Open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Music Player.app"]
  end

  zap trash: []
end
