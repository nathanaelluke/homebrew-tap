cask "rspc@beta" do
  version "0.2.0-beta.3"

  on_macos do
    sha256 "ae7d7ecd0956c49fbe1dfb1f3b9d4ec5e5e0c057c2bf616127b00d5034adb519"

    url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.3/rspc-#{version}-aarch64-apple-darwin.tar.gz"

    depends_on arch: :arm64
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "09f9d1294179bf1007e6eee9df42766e9bfefa22b200c94aa775a0b3ce5aad1a"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.3/rspc-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    end
    on_intel do
      sha256 "e6f069b03d5c27e904680412681a293526eb353e4144faf83d0655b262459848"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.3/rspc-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    end
  end

  name "rspc"
  desc "Terminal music player for Spotify, local files and streams"
  homepage "https://github.com/nathanaelluke/rspc"

  conflicts_with cask: "rspc"
  depends_on cask: "spotify-soloist"
  depends_on formula: "openssl@3"

  binary "rspc-#{version}/bin/rspc"
  binary "rspc-#{version}/bin/rspc-ui"

  caveats <<~EOS
    Run `rspc` to sign in. Spotify requires your own Soloist API key.
    See https://github.com/nathanaelluke/rspc/blob/main/README.md#spotify-setup
    Refresh expiring builds with: brew upgrade --cask --greedy spotify-soloist
    Stop rspc before replacing its running player.
  EOS
end
