cask "strata" do
  version "0.4.0"
  sha256 "a0e53179b3678cd159191889f40c4d4deebc5d0883b1c920bf3ed001dd1dc0f2"

  url "https://github.com/izadoesdev/strata/releases/download/v#{version}/Strata-#{version}-arm64.tar.xz"
  name "Strata"
  desc "See what uses disk space and what's safe to remove"
  homepage "https://github.com/izadoesdev/strata"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Strata.app"
  binary "#{appdir}/Strata.app/Contents/MacOS/Strata", target: "strata"
  bash_completion "#{appdir}/Strata.app/Contents/Resources/strata.bash"
  zsh_completion "#{appdir}/Strata.app/Contents/Resources/_strata"
  fish_completion "#{appdir}/Strata.app/Contents/Resources/strata.fish"

  zap trash: [
    "~/Library/Application Support/dev.izadoes.strata",
    "~/Library/Caches/dev.izadoes.strata",
    "~/Library/Preferences/dev.izadoes.strata.plist",
  ]

  caveats <<~EOS
    Strata is ad hoc signed and has not been notarized by Apple.
    Open Strata.app before using the CLI. If macOS blocks it, review
    https://support.apple.com/en-us/102445
  EOS
end
