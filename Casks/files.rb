cask "files" do
  version "0.1.0"
  sha256 "35ed44a8c66d710b3ae072424151e3025c071c6ed281aca2270ce7ffbd6ca067"

  url "https://github.com/carlosxfelipe/files/releases/download/v#{version}/Files-#{version}-darwin-arm64.dmg"
  name "Files"
  desc "Fast macOS file manager in Rust & GPUI inspired by GNOME Files"
  homepage "https://github.com/carlosxfelipe/files"

  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "Files.app"
  binary "#{appdir}/Files.app/Contents/MacOS/files"

  postflight_steps do
    # Removes the quarantine attribute so macOS doesn't block the ad-hoc signed app
    run "/usr/bin/xattr",
        args:         ["-cr", "{{appdir}}/Files.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/org.gnome.files-gpui",
    "~/Library/Caches/org.gnome.files-gpui",
    "~/Library/Preferences/com.carlosxfelipe.files.plist",
    "~/Library/Saved Application State/com.carlosxfelipe.files.savedState",
  ]
end
