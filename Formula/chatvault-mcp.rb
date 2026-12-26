class ChatvaultMcp < Formula
  desc "On-device Desktop Chat 4.x MCP server with SQLCipher 4 decryption"
  homepage "https://github.com/Popcornnnnnnnn/chatvault-mcp"
  url "https://github.com/Popcornnnnnnnn/chatvault-mcp/releases/download/v0.9.2/popcornnn_chatvault_mcp-0.9.2.tar.gz"
  sha256 "6f91500a9916ac75b5a39edd0c21cbb0bb399098fdf8208f3e0facb0f6bfb750"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "c6593bb840986a229903d02055a993c29bd51734cd9fcd6016c126ed8d184c5d"
    sha256 arm64_sequoia: "396dd1f23f4e530fea9b67d752d359a953f47a1cc0fb898af781b274333fca73"
  end

  depends_on :macos
  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system formula_opt_bin("python@3.12")/"python3.12", "-m", "venv", venv
    ENV["PIP_DISABLE_PIP_VERSION_CHECK"] = "1"
    system venv/"bin/pip", "install", "--no-cache-dir", "--prefer-binary", ".[media]"
    bin.install_symlink venv/"bin/chatvault-mcp"
    bin.install_symlink venv/"bin/popcornnn-chatvault-mcp"
  end

  def caveats
    <<~EOS
      Grant Full Disk Access to your terminal or IDE in System Settings > Privacy & Security.
      For Desktop Chat 4.1/4.2 LLDB key extraction, run once:
        sudo DevToolsSecurity -enable
        sudo dscl . append /Groups/_developer GroupMembership "$(whoami)"

      Get started:
        chatvault-mcp doctor
        chatvault-mcp setup
        chatvault-mcp demo
        chatvault-mcp info
        chatvault-mcp upgrade --check
    EOS
  end

  test do
    assert_match "0.9.2", shell_output("#{bin}/chatvault-mcp --version")
    assert_match "0.9.2", shell_output("#{bin}/popcornnn-chatvault-mcp --version")
    assert_match "daemon", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "open-loops", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "send-queue", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "--files", shell_output("#{bin}/chatvault-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
