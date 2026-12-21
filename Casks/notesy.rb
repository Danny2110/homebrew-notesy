cask "notesy" do
  version "4.0.0"
  sha256 "6e9de940fcba0c8e80e19089b25042d04ec92f64ffdb1e4554c123b27f0900ca"

  url "https://github.com/Danny2110/Notesy/releases/download/v#{version}/Notesy.app.zip",
      verified: "github.com/Danny2110/Notesy/"
  name "Notesy"
  desc "Notes app with a canvas for ideas"
  homepage "https://danny2110.github.io/Notesy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Notesy.app"

  uninstall quit: "com.notesy.app"

  zap trash: [
    "~/Library/Application Support/CanvasNotes",
    "~/Library/Application Support/Notesy",
    "~/Library/Preferences/com.notesy.app.plist",
    "~/Library/Saved Application State/com.notesy.app.savedState",
  ]

  caveats <<~EOS
    Notesy is signed ad hoc rather than notarized, so macOS may block the
    first launch. If that happens, right-click Notesy in Applications and
    choose Open once.
  EOS
end
