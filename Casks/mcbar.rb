cask "mcbar" do
  version "1.0.2"
  sha256 "7ed41fc7df9d88a9012e025e65ddfacea0dee14f3e49d79e4a0a946c0b3f7957"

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
