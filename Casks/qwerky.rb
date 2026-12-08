cask "qwerky" do
  version "0.1.0"
  sha256 "35ea345c560bf4e6569470a202c975c5166914ef20fffc16fc48f9c171805fcd"

  url "https://github.com/jefkoslowski/Qwerky/releases/download/v#{version}/Qwerky.dmg"
  name "Qwerky"
  desc "Keyboard launcher for apps, files and plugins"
  homepage "https://github.com/jefkoslowski/Qwerky"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Qwerky.app"

  zap trash: [
    "~/Library/Application Support/Qwerky",
    "~/Library/Logs/Qwerky",
    "~/Library/Preferences/io.github.jefkoslowski.qwerky.plist",
  ]

  caveats <<~EOS
    Qwerky is signed with its own certificate and is not notarized by Apple,
    so macOS blocks the first open. To allow it once:

      1. Open Qwerky. When macOS says it could not verify the app, click Done.
      2. Open System Settings > Privacy & Security and click Open Anyway.
         Enter your Mac password if asked.
      3. On the next warning, click Open Anyway again.

    On macOS 15 and later, Control-click > Open does not bypass this check.
  EOS
end
