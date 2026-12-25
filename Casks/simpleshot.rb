cask "simpleshot" do
  version "1.0.3"
  sha256 "b01fd7cb0a4062529bea9b63daebe5a87e337ba69ccba8939cd8cc8f7630ede3"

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
