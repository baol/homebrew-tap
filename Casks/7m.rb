cask "7m" do
  version "0.3.0"
  sha256 "307a52b7ddfb063925e406d643f10174482721bbc49a8e297f318072e828ecb7"

  url "https://github.com/baol/7m/releases/download/v#{version}/7m-#{version}-macos-arm64.dmg"
  name "7m"
  desc "Low-fi driving game with sim-level physics"
  homepage "https://github.com/baol/7m"

  depends_on arch: :arm64
  depends_on :macos

  app "7m.app"

  zap trash: "~/Library/Application Support/7m"
end
