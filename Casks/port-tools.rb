cask "port-tools" do
  version "1.0.8"
  sha256 "69137f4920f1312989ffd8d0c5a5caf6d544617def7917e7ffa5285eebf33e09"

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
