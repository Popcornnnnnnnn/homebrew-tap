cask "port-tools" do
  version "1.0.9"
  sha256 "a4e2ab55abd02a5e5bef00c2a67075f500b3ee35ae80059fa2ddf7f73a3cbad7"

  url "https://github.com/Popcornnnnnnnn/port-tools/releases/download/v#{version}/Port-Tools-#{version}.dmg"
  name "Port Tools"
  desc "Local-first macOS menu-bar control plane for localhost dev services"
  homepage "https://github.com/Popcornnnnnnnn/port-tools"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Port Tools.app"
end
