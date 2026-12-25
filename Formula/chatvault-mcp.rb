class ChatvaultMcp < Formula
  desc "On-device Desktop Chat 4.x MCP server with SQLCipher 4 decryption"
  homepage "https://github.com/Popcornnnnnnnn/chatvault-mcp"
  url "https://github.com/Popcornnnnnnnn/chatvault-mcp/releases/download/v0.8.1/popcornnn_chatvault_mcp-0.8.1.tar.gz"
  sha256 "1172c141592a003a4389780f454f38258152ca62ca7ca198c7addae20593267e"
  license "GPL-3.0-or-later"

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
    assert_match "0.8.1", shell_output("#{bin}/chatvault-mcp --version")
    assert_match "0.8.1", shell_output("#{bin}/popcornnn-chatvault-mcp --version")
    assert_match "daemon", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "open-loops", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "send-queue", shell_output("#{bin}/chatvault-mcp --help")
    assert_match "--files", shell_output("#{bin}/chatvault-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
