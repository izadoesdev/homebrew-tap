cask "raster" do
  version "0.6.0"
  sha256 "477686cb5d1ac63b1b4ff6dd2350b90b9cfcf3090dad30ec0056d47247c8cf38"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.tar.xz"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/raster-cli", target: "raster"
end
