cask "simpleshot" do
  version "1.0.2"
  sha256 "9f359952cf77aa9c93b40b82cfee2459e9cb58fa0ea2a341da3f51a4a29fc6d1"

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
