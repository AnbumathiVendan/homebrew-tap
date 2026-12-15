cask "whitedictate" do
  version "2.0.0"
  sha256 "2ae37adbf32688606caced5ef7687c313d02bf7cb576ca77456081dc60c22665"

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
