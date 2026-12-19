cask "raster" do
  version "0.3.0"
  sha256 "350c65115a5110d7fe2c75d6ad3f180226a747ec86ae7fadbeb1b485e6b1c0e4"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.tar.xz"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/raster-cli", target: "raster"
end
