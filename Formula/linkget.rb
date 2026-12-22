class Linkget < Formula
  desc "Save post photos, videos, audio, and articles to macOS Photos or a folder"
  homepage "https://github.com/Popcornnnnnnnn/linkget"
  url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.0/linkget-0.5.0.tar.gz"
  version "0.5.0"
  sha256 "f0d554b50779795e73c0cb878e38362190ac582085df02e6bdd656f31a859bec"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    manifest_sha256 "b8b961357d994c59b50be94770cacd14d9f14f188136950fae063b5c7cd33bb9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "415de60684e14c201c8dda21741b49451dfdcfaa7684db0d7ceb71dd1b8bab95"
  end

  depends_on "cryptography"
  depends_on "deno"
  depends_on "exiftool"
  depends_on "ffmpeg"
  depends_on "gallery-dl"
  depends_on :macos
  depends_on "python@3.14"
  depends_on "yt-dlp"

  resource "linkget-pan" do
    on_arm do
      url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.0/linkget-pan-darwin-arm64.tar.gz"
      sha256 "67428f12e900e985d47c136cd9fd4bcea62078531e5f3c755760eaa47bdf8a80"
    end
    on_intel do
      url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.0/linkget-pan-darwin-amd64.tar.gz"
      sha256 "63ca8da4be2c7cf5ebd32f64ecad335ff65544e7d20de089941d8c6a8642aa4d"
    end
  end

  def install
    libexec.install "src/linkget"
    resource("linkget-pan").stage { bin.install "linkget-pan" }
    (bin/"linkget").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("python@3.14")}/python3.14" "#{libexec}/linkget/cli.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run linkget and paste a post link. Use --folder to save to the current folder.
      Run linkget install-menubar to add the macOS app.
      Use linkget config to view or change your default save destination.
      Verified owned copies may be cleaned; shared or uncertain originals are retained.
      Uninstalling does not remove your downloads or saved account data.
    EOS
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/linkget --version")
    assert_match "release", shell_output("#{bin}/linkget install-menubar --dest #{testpath}/apps --dry-run --json")
    system formula_opt_bin("python@3.14")/"python3.14", "-c", "import cryptography"
    assert_match "upgrade", shell_output("#{bin}/linkget upgrade --help")
    assert_match "Instagram", shell_output("#{bin}/linkget sites")
    assert_match "--folder [FOLDER]", shell_output("#{bin}/linkget help")
    assert_match "Public access", shell_output("LINKGET_HOME=#{testpath}/data #{bin}/linkget auth")
    with_env("LINKGET_HOME" => "#{testpath}/data") do
      assert_match "\"binary_ready\": true", shell_output("#{bin}/linkget pan providers --json")
      assert_match "Photos", shell_output("#{bin}/linkget config")
      assert_match "Saved", shell_output("#{bin}/linkget config --folder")
      assert_match "Current folder", shell_output("#{bin}/linkget config")
    end
  end
end
