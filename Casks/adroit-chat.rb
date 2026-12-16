cask "adroit-chat" do
  version "0.17.1"
  sha256 "b651a23fd2c9579d4ecdec159c2f6399b000d1c6be05bb0b9eece8778fc1fea8"

  url "https://github.com/adroit-app/adroit-chat/releases/download/v#{version}/adroit-chat_#{version}_aarch64.dmg"
  name "Adroit Chat"
  desc "Chat window for any coding agent that speaks the Agent Client Protocol"
  homepage "https://github.com/adroit-app/adroit-chat"

  depends_on arch: :arm64

  app "Adroit Chat.app"
  binary "#{appdir}/Adroit Chat.app/Contents/MacOS/adroit-chat"

  # Adroit Chat is signed by a self-signed certificate, not by an Apple
  # Developer ID, nor notarized, so Gatekeeper refuses the quarantined bundle
  # ("damaged") and Homebrew no longer offers --no-quarantine.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Adroit Chat.app"]
  end
end
