cask "dreamail" do
  version "0.13.4"
  sha256 "266bf2a9c509f03fa593b33489943dd5f8ac726a099a2e84237274cc4b4d7e23"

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
