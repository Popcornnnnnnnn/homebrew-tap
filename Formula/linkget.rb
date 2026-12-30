class Linkget < Formula
  desc "Save post photos, videos, audio, and articles to macOS Photos or a folder"
  homepage "https://github.com/Popcornnnnnnnn/linkget"
  url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.8/linkget-0.5.8.tar.gz"
  version "0.5.8"
  sha256 "9be48746f0ee9711d6a3deeddf209d2a26d13c5ecccbb070df108523b9f227c8"
  license "MIT"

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
      url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.8/linkget-pan-darwin-arm64.tar.gz"
      sha256 "5497b53b419849942947639d9d7ed10ce802f11b601dfcb8d06bb181229700a0"
    end
    on_intel do
      url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.5.8/linkget-pan-darwin-amd64.tar.gz"
      sha256 "d4b56e0057b0db15a340af08fe8e1c80c450cb9fd641130dfbbb2f021077661b"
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
    assert_match "0.5.8", shell_output("#{bin}/linkget --version")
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
