cask "wordtail" do
  version "1.0.1"
  sha256 "7e25ea0138fef2d98ebb0d86218b2c46080978b058a838af61f5d96048e838de"

  url "https://github.com/Popcornnnnnnnn/word-tail/releases/download/v#{version}/WordTail-v#{version}-macOS.zip"
  name "WordTail"
  desc "Zero-LLM single-word inline ghost-text autocomplete for macOS"
  homepage "https://github.com/Popcornnnnnnnn/word-tail"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "WordTail.app"
end
