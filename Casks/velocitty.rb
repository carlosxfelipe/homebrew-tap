cask "velocitty" do
  version "2.0.2"
  sha256 "2958c7c4615da0407098a03c86184edc74a192aaf932e589b62bec145f37f93b"

  url "https://github.com/carlosxfelipe/velocitty/releases/download/v#{version}/Velocitty-#{version}-darwin-arm64.dmg"
  name "Velocitty"
  desc "Fast, intuitive terminal emulator in Rust & GPUI"
  homepage "https://github.com/carlosxfelipe/velocitty"

  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "Velocitty.app"
  binary "#{appdir}/Velocitty.app/Contents/MacOS/velocitty"

  postflight_steps do
    # Removes the quarantine attribute so macOS doesn't block the ad-hoc signed app
    run "/usr/bin/xattr",
        args:         ["-cr", "{{appdir}}/Velocitty.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/org.x.velocitty",
    "~/Library/Caches/org.x.velocitty",
    "~/Library/Preferences/com.carlosxfelipe.velocitty.plist",
    "~/Library/Saved Application State/com.carlosxfelipe.velocitty.savedState",
  ]
end
