cask "b-side" do
  version "0.3.0"
  sha256 "f6e5e6193660ee465c1f4a25498beaf7181b734d987ee077239315342d14b3ee"

  url "https://github.com/izadoesdev/b-side/releases/download/v#{version}/B-Side-#{version}-arm64.tar.xz"
  name "B-Side"
  desc "Native Spotify player with a cached library and synced lyrics"
  homepage "https://github.com/izadoesdev/b-side"

  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on cask: "spotify-soloist"

  app "B-Side.app"

  caveats <<~EOS
    First launch requires a personal Spotify Soloist key and Spotify Connect pairing.
    Follow https://github.com/izadoesdev/b-side#first-launch before opening B-Side.
  EOS
end
