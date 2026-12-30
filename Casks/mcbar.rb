cask "mcbar" do
  version "1.0.3"
  sha256 "8aaaa84216b1616736d02f47269e7036bad54aa77e74db57b76bdba1f59e118b"

  url "https://github.com/hagema-tech/McBar/releases/download/v#{version}/McBar-#{version}.zip"
  name "McBar"
  desc "Lightweight native macOS menu bar system monitor for Apple Silicon"
  homepage "https://github.com/hagema-tech/McBar"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "McBar.app"

  zap trash: [
    "~/Library/Preferences/com.ilhamromadhani.mcbar.plist",
  ]
end
