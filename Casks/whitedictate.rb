cask "whitedictate" do
  version "2.5.0"
  sha256 "425042710207fb01c03d1863cff431fffcab7ed977b3be074979193ed1423289"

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
