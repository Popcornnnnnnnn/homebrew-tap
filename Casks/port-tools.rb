cask "port-tools" do
  version "1.0.7"
  sha256 "1ffb55d27602a5d534c47a548f68c822d72be8429d3547eb0c4b780a7862d2e2"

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
