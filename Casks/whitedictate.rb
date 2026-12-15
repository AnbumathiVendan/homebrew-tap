cask "whitedictate" do
  version "2.1.0"
  sha256 "35033b6485b6f56e946d361d1d1f7afb92373b954c9bdcac50d9135ce813c665"

  url "https://github.com/AnbumathiVendan/WhiteDictate/releases/download/v#{version}/WhiteDictate-#{version}-macOS-arm64.dmg"
  name "WhiteDictate"
  desc "Private on-device macOS voice dictation and Markdown notetaker"
  homepage "https://anbumathivendan.github.io/WhiteDictate/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "WhiteDictate.app"

  caveats <<~EOS
    WhiteDictate is ad-hoc signed. On first launch, right-click the app and choose Open, or run:
      xattr -cr /Applications/WhiteDictate.app
  EOS
end
