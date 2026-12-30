cask "socketsweep" do
  version "1.10.0"
  sha256 "978b5e9ba55723fbeaa1ab0ec2229da293d93c9ff811c058815d4c08b0a64879"

  url "https://github.com/VishnuSrivatsava/SocketSweep/releases/download/v#{version}/SocketSweep_#{version}_universal.dmg"
  name "SocketSweep"
  desc "Fast Android storage analyzer over USB/ADB"
  homepage "https://vishnusrivatsava.github.io/SocketSweep/"

  livecheck do
    url "https://github.com/VishnuSrivatsava/SocketSweep"
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "SocketSweep.app"

  zap trash: [
    "~/Library/Application Support/com.mathcuber.socketsweep",
    "~/Library/Caches/com.mathcuber.socketsweep",
    "~/Library/WebKit/com.mathcuber.socketsweep",
  ]

  caveats <<~EOS
    SocketSweep requires macOS 13.3+ and an Android 12+ device with USB debugging enabled.

    Because the app is signed ad hoc (not notarized with an Apple Developer ID), macOS
    will show a Gatekeeper warning on first launch. After verifying SHA256SUMS, either:
      1. Click Done, open System Settings -> Privacy & Security, and click Open Anyway.
      2. Or run: xattr -cr /Applications/SocketSweep.app

    If macOS asks for Local Network permission, you can choose Don't Allow for USB use.
  EOS
end
