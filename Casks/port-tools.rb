cask "port-tools" do
  version "1.0.10"
  sha256 "cc012266309f210005680c98186b0c04035640b5f14b886965596c598d120ef0"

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
