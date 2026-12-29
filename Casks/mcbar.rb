cask "mcbar" do
  version "1.0.0"
  sha256 "cecca6d3da450ece1a152f18e83296b160003221833051605d45e665d1bb780a"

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
