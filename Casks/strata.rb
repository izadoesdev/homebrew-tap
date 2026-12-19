cask "strata" do
  version "0.1.0"
  sha256 "942c57b75ad8fe61ed35468c90e85e9f4361ed5c958159981f4921223d3df336"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/strata-v#{version}/Strata-#{version}-arm64.tar.xz"
  name "Strata"
  desc "Find large folders, build artifacts and duplicate files across drives"
  homepage "https://github.com/izadoesdev/homebrew-tap#strata"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Strata.app"
  binary "#{appdir}/Strata.app/Contents/MacOS/Strata", target: "strata"

  caveats <<~EOS
    Strata is ad hoc signed and has not been notarized by Apple.
    Open Strata.app before using the CLI. If macOS blocks it, review
    https://support.apple.com/en-us/102445
  EOS
end
