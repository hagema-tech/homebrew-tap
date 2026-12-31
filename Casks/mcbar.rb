cask "mcbar" do
  version "1.1.0"
  sha256 "68570a74936eb5e5bc36d085c6e1625c5907eef6d6fff5de351ad1994ab05d57"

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
