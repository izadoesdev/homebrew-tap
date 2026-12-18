cask "raster" do
  version "0.2.2"
  sha256 "c3e4011696400d24e46a01f6d9e0065abd8d410dffa556648921c6296c26dd23"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.zip"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
end
