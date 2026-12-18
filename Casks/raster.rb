cask "raster" do
  version "0.2.1"
  sha256 "523693a69d27f615a8f97c54b63bd14d95367dab36534b93ea04cd33c588dbdf"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.zip"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
end
