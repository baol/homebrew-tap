cask "7m" do
  version "0.2.1"
  sha256 "b6cbf45c291f1bd6a8e380395324b31bc9ff7913be4ee053f71c5141dfb648fc"

  url "https://github.com/baol/7m/releases/download/v#{version}/7m-#{version}-macos-arm64.dmg"
  name "7m"
  desc "Low-fi driving game with sim-level physics"
  homepage "https://github.com/baol/7m"

  depends_on arch: :arm64
  depends_on :macos

  app "7m.app"

  zap trash: "~/Library/Application Support/7m"

  caveats <<~EOS
    7m is not signed with an Apple Developer ID, so macOS blocks its first start.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/7m.app"
    or try to open it once, then use System Settings > Privacy & Security > Open Anyway.
  EOS
end
