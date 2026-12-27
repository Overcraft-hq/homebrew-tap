cask "overterm" do
  version "2.0.6"
  sha256 "dc13261ac2a6ebd51d9ffdda9c8e5c26db6048192ba3ee3d30ba7a918eada37a"

  url "https://github.com/Overcraft-hq/overterm/releases/download/v#{version}/Overterm-#{version}.dmg"
  name "Overterm"
  desc "Terminal for working with AI agents, built on libghostty"
  homepage "https://overterm.overcraft.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Overterm.app"

  zap trash: [
    "~/Library/Application Support/Overterm",
    "~/Library/Caches/io.github.overcraft-hq.overterm",
    "~/Library/HTTPStorages/io.github.overcraft-hq.overterm",
    "~/Library/Preferences/io.github.overcraft-hq.overterm.plist",
    "~/Library/Saved Application State/io.github.overcraft-hq.overterm.savedState",
    "~/Library/WebKit/io.github.overcraft-hq.overterm",
  ]

  caveats <<~EOS
    Overterm is signed ad hoc and not notarized, so macOS blocks the first
    open (right-click → Open no longer gets past this on macOS 15):
      1. Open Overterm and choose Done when macOS says it was not opened.
      2. System Settings → Privacy & Security → Open Anyway, then your
         password and Open Anyway again.
    Or remove the quarantine mark instead:
      xattr -dr com.apple.quarantine #{appdir}/Overterm.app
    Each update is a new app to macOS, so a permission such as the
    microphone may be asked for again.
    Step by step: https://github.com/Overcraft-hq/overterm#the-first-open
  EOS
end
