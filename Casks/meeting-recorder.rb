cask "meeting-recorder" do
  version "0.1.1"
  sha256 "1aff2ac6dc424fe9347552fee8a89c52e2ae5bf1e45e235abf6000af08bb5839"

  url "https://github.com/jefkoslowski/MeetingRecorder/releases/download/v#{version}/Meeting-Recorder.dmg"
  name "Meeting Recorder"
  desc "Record meetings and transcribe them locally, with speakers and chapters"
  homepage "https://jefkoslowski.github.io/MeetingRecorder/"

  auto_updates true
  depends_on macos: :tahoe

  app "Meeting Recorder.app"

  zap trash: [
    "~/Library/Application Support/FluidAudio/Models/nemotron-3-diarization",
    "~/Library/Application Support/FluidAudio/Models/parakeet-tdt-0.6b-v3",
    "~/Library/Application Support/Meeting Recorder",
    "~/Library/Caches/io.github.jefkoslowski.meetingrecorder",
    "~/Library/HTTPStorages/io.github.jefkoslowski.meetingrecorder",
    "~/Library/Logs/Meeting Recorder",
    "~/Library/Preferences/io.github.jefkoslowski.meetingrecorder.plist",
  ]

  caveats <<~EOS
    Meeting Recorder is signed with its own certificate and is not notarized by Apple,
    so macOS blocks the first open. To allow it once:

      1. Open Meeting Recorder. When macOS says it cannot verify the app, click Done.
      2. Open System Settings > Privacy & Security, find the message about
         Meeting Recorder, and click Open Anyway. Enter your Mac password if asked.
      3. On the next warning, click Open Anyway again.

    On macOS 15 and later, Control-click > Open does not bypass this check.
  EOS
end
