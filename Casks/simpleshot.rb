cask "simpleshot" do
  version "1.0"
  sha256 "067e124fa5398b505834339264423dc6721e7a6d4ef35d7f75a1048b42b28c89"

  url "https://github.com/smmadhu/simpleshot/releases/download/v#{version}/SimpleShot-#{version}.dmg"
  name "SimpleShot"
  desc "Screenshots, annotations, OCR and screen recordings"
  homepage "https://github.com/smmadhu/simpleshot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SimpleShot.app"

  uninstall quit: "com.smmadhu.simpleshot"

  zap trash: "~/Library/Preferences/com.smmadhu.simpleshot.plist"
end
