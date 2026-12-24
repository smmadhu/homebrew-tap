cask "simpleshot" do
  version "1.0.1"
  sha256 "c7e9374234dd4f4f3440bb2cddc84ceba2a30bb913abdfaf13c78d51b319f8b4"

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
