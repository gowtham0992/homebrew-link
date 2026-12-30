cask "linkbar" do
  version "1.7.0"
  sha256 "7332daba297c6a62f88fb684b8e97b5683314e1ce0cd1003a41bf6ee04aa77d0"

  url "https://github.com/gowtham0992/link/releases/download/v7.0.0/LinkBar-#{version}.zip"
  name "LinkBar"
  desc "Link's agent memory, ambient in the menu bar"
  homepage "https://github.com/gowtham0992/link"

  depends_on formula: "gowtham0992/link/link"
  depends_on macos: :sonoma

  app "LinkBar.app"

  # LinkBar ships unsigned (open source, no Apple Developer certificate).
  # Homebrew quarantines staged apps by default, which would block first
  # launch of an unsigned bundle; clearing the flag here restores the normal
  # double-click experience. Verified on macOS 15 and 26.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LinkBar.app"]
  end

  zap trash: []
end
