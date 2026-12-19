cask "b-side" do
  version "0.2.1"
  sha256 "c9e1bc91470eab6b10a15c11740bb202af012806b1dfbd010ca5e56699e33e60"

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
