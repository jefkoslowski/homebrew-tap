cask "qwerky" do
  version "0.6.0"
  sha256 "f3ba9b4f153ee313bd450907d81fc64512a467bb07a42718a8be1a4d64ce1c1d"

  url "https://github.com/jefkoslowski/Qwerky/releases/download/v#{version}/Qwerky.dmg"
  name "Qwerky"
  desc "Keyboard launcher for apps, files and plugins"
  homepage "https://jefkoslowski.github.io/Qwerky/"

  auto_updates true
  depends_on macos: :sequoia

  app "Qwerky.app"

  zap trash: [
    "~/Library/Application Support/Qwerky",
    "~/Library/Logs/Qwerky",
    "~/Library/Preferences/io.github.jefkoslowski.qwerky.plist",
  ]
end
