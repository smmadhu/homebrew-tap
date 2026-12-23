cask "focuspad" do
  version "2.0.0"
  sha256 "a96e976935198c452ce2366cea218daeb57107185a4373e91e7206cdc6eed703"

  url "https://github.com/smmadhu/FocusPad/releases/download/v#{version}/FocusPad-#{version}.dmg"
  name "FocusPad"
  desc "Floating focus panel with task notes, timer and stopwatch"
  homepage "https://github.com/smmadhu/FocusPad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "FocusPad.app"

  uninstall quit: "com.smmadhu.focuspad"

  zap trash: [
    "~/Library/Application Support/FocusPad",
    "~/Library/Preferences/com.smmadhu.focuspad.plist",
  ]
end
