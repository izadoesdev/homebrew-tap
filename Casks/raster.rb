cask "raster" do
  version "0.5.0"
  sha256 "873df625cb3f782bc6ad625f4e2218cd97299159edf13503ac6e3d40d87e38b9"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.tar.xz"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/raster-cli", target: "raster"
end
