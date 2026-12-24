cask "strata" do
  version "0.2.0"
  sha256 "d4c6308d5546d5678e608b632ce17ffc9ad1d79247df8e5ffa535fbbd023f517"

  url "https://github.com/izadoesdev/homebrew-tap/releases/download/strata-v#{version}/Strata-#{version}-arm64.tar.xz"
  name "Strata"
  desc "Explore disk usage and find Git worktrees and duplicate files"
  homepage "https://github.com/izadoesdev/homebrew-tap#strata"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Strata.app"
  binary "#{appdir}/Strata.app/Contents/MacOS/Strata", target: "strata"

  zap trash: [
    "~/Library/Caches/dev.izadoes.strata",
    "~/Library/Preferences/dev.izadoes.strata.plist",
  ]

  caveats <<~EOS
    Strata is ad hoc signed and has not been notarized by Apple.
    Open Strata.app before using the CLI. If macOS blocks it, review
    https://support.apple.com/en-us/102445
  EOS
end
