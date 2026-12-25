cask "rspc@beta" do
  version "0.2.0-beta.2"

  on_macos do
    sha256 "787eb060bf1e6cf8042d4c5aa1f99d37c57d915ba2c3748a7cc003612ec0f019"

    url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.2/rspc-#{version}-aarch64-apple-darwin.tar.gz"

    depends_on arch: :arm64
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "f9e9540c2a44054fdfa01186df7ddba0b81b6586e9d698f14ccb2983023024bc"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.2/rspc-#{version}-aarch64-unknown-linux-gnu.tar.gz"
    end
    on_intel do
      sha256 "4db803743bade8f9858fcc8d17127de9156dba1b098155a3114c838096b7558b"
      url "https://github.com/nathanaelluke/rspc/releases/download/v0.2.0-beta.2/rspc-#{version}-x86_64-unknown-linux-gnu.tar.gz"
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
