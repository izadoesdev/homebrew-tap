cask "b-side" do
  version "0.2.2"
  sha256 "dbed48150c8cb9a09e657923e39518e062d287c8d9d1f41735d5683b0a356aef"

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
