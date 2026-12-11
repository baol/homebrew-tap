cask "7m" do
  version "0.1.0"
  sha256 "14b4ec8a2897b258b431f247e0b12739bde7c3c854b3635afec94d9178dd6bd3"

  url "https://github.com/baol/7m/releases/download/v#{version}/7m-#{version}-macos-arm64.dmg"
  name "7m: Parking Lot Drift"
  desc "Low-fi parking-lot drift game with sim-level physics"
  homepage "https://github.com/baol/7m"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "7m.app"

  # The app is not signed with an Apple Developer ID; without this macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/7m.app"]
  end

  zap trash: "~/Library/Application Support/7m"
end
