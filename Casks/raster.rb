cask "raster" do
  version "0.4.0"
  sha256 "2976c59ab35b0ddac5900fc845dbf78163416e2cb157fb3b07b2f188e9e15493"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/raster-v#{version}/Raster-#{version}-arm64.tar.xz"
  name "Raster"
  desc "Monitor resource usage locally and on remote devices over SSH"
  homepage "https://github.com/izadoesdev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Raster.app"
  binary "#{appdir}/Raster.app/Contents/MacOS/raster-cli", target: "raster"
end
