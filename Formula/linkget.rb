class Linkget < Formula
  desc "Save post photos, videos, audio, and articles to macOS Photos or a folder"
  homepage "https://github.com/Popcornnnnnnnn/linkget"
  url "https://github.com/Popcornnnnnnnn/linkget/releases/download/v0.4.0/linkget-0.4.0.tar.gz"
  sha256 "6431788d03d5488f9f65ad08f24902a0fbc94f456bbe46d38addaa7b86cad1e5"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "a89ed749272b4fa614c0b5dc00a6b2591ac39b99e6de35d69bc68ac593b14ded"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "665100970983217450808fec73c96feb6ea5cec505eb588eb8b7cf5863821f58"
  end

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "exiftool"
  depends_on "gallery-dl"
  depends_on :macos
  depends_on "python@3.14"
  depends_on "yt-dlp"

  def install
    libexec.install "src/linkget"
    (bin/"linkget").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("python@3.14")}/python3.14" "#{libexec}/linkget/cli.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run linkget and paste a post link. Use --folder to save to the current folder.
      Use linkget config to view or change your default save destination.
      Verified owned copies may be cleaned; shared or uncertain originals are retained.
      Uninstalling does not remove your downloads or saved account data.
    EOS
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/linkget --version")
    assert_match "upgrade", shell_output("#{bin}/linkget upgrade --help")
    assert_match "Instagram", shell_output("#{bin}/linkget sites")
    assert_match "--folder [FOLDER]", shell_output("#{bin}/linkget help")
    assert_match "Public access", shell_output("LINKGET_HOME=#{testpath}/data #{bin}/linkget auth")
    with_env("LINKGET_HOME" => "#{testpath}/data") do
      assert_match "Photos", shell_output("#{bin}/linkget config")
      assert_match "Saved", shell_output("#{bin}/linkget config --folder")
      assert_match "Current folder", shell_output("#{bin}/linkget config")
    end
  end
end
