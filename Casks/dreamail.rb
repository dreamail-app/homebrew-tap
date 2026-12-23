cask "dreamail" do
  version "0.14.1"
  sha256 "f29d5213ff3b7b040ac73c49704a0a610a3d3f1a4a09c37a95bda9536d4cb9b4"

  url "https://github.com/dreamail-app/dreamail/releases/download/v#{version}/DreaMail-#{version}.dmg"
  name "DreaMail"
  desc "Native client for Gmail and Google Workspace"
  homepage "https://dreamail.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "DreaMail.app"

  zap trash: [
    "~/Library/Application Scripts/io.github.bateman.DreaMail",
    "~/Library/Containers/io.github.bateman.DreaMail",
    "~/Library/Logs/DreaMailRelauncher.log",
  ]

  caveats <<~EOS
    DreaMail is not notarized by Apple yet. The first time you open it, macOS
    says it cannot verify the app: click Done, open
    System Settings > Privacy & Security, scroll down and click Open Anyway
    next to the DreaMail message. You only do this once.
  EOS
end
