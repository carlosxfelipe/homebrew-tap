cask "velocitty" do
  version "2.0.0"
  sha256 "f43b4bf95cd624fd64e112217ce0e387ab476063cad65f552f24fc6c75130e4f"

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
