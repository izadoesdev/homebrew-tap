cask "raster" do
  version "0.1.0"
  sha256 "58961e98fcfcea4bb4973877591e320179d93b6128dc616c0894794bd428faee"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.zip"
  name "Raster"
  desc "Monitor CPU, memory, disk, and network usage by app"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
end
