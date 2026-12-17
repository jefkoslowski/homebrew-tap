cask "meeting-recorder" do
  version "0.2.0"
  sha256 "72a75c1b4589494d2fe1b73ed9b82c0b561ffa260b249e8f1717ae76fbbe3e2c"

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
end
