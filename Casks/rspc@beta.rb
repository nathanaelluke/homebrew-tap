cask "rspc@beta" do
  version "0.2.0-beta.1"

  on_macos do
    sha256 "183db3f4f931dba5b465fefd239df675f9d9aabf3fc8b3f3ed48d616b33ac1bc"

    url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.1/rspc-#{version}-aarch64-apple-darwin.tar.gz"

    depends_on arch: :arm64
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "a57fb8a25851a2f5d66018fb5ff498aacb7959686fee9125927d8af33dddeb3b"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.1/rspc-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    end
    on_intel do
      sha256 "aee5980fc13a9a801119f0059e4151f68a8b98bb6e6ca0f17fd7eb0a2a1fc808"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.1/rspc-#{version}-x86_64-unknown-linux-gnu.tar.gz"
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
