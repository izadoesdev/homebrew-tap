cask "raster" do
  version "0.3.0"
  sha256 "379ce5c0a19ee9e1e5604dfdeb7f99e56f7ddf03d4b6d12c7d9f8f5195992f2e"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.tar.xz"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/raster-cli", target: "raster"
end
