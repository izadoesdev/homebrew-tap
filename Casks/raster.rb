cask "raster" do
  version "0.3.0"
  sha256 "3959779cb6c8df8d6f2371066d4c042a9dd6f2fd2c9665e096917321ef19562d"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.zip"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/Raster", target: "raster"
end
