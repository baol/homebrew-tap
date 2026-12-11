cask "7m" do
  version "0.1.0"
  sha256 "14b4ec8a2897b258b431f247e0b12739bde7c3c854b3635afec94d9178dd6bd3"

  url "https://github.com/baol/7m/releases/download/v#{version}/7m-#{version}-macos-arm64.dmg"
  name "7m: Parking Lot Drift"
  desc "Low-fi parking-lot drift game with sim-level physics"
  homepage "https://github.com/baol/7m"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "7m.app"

  zap trash: "~/Library/Application Support/7m"

  caveats <<~EOS
    7m is not signed with an Apple Developer ID, so macOS blocks its first start.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/7m.app"
    or try to open it once, then use System Settings > Privacy & Security > Open Anyway.
  EOS
end
