cask "mcbar" do
  version "1.0.1"
  sha256 "d335b7b4678a383d18efa129a68a0254e33b26b5878988b96affad7a7580cca0"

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
