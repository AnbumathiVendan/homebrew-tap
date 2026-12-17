cask "whitedictate" do
  version "2.2.0"
  sha256 "fc98f0d082831afc81c76e502d3314fe98887aa2e462a74af75e1b8217d7bbaf"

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
