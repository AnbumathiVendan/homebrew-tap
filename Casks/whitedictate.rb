cask "whitedictate" do
  version "2.1.0"
  sha256 "b4e1c82b47fb8470bfacae0c37b83a034d2b2a1fe19a11d158b37e4414d147fe"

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
