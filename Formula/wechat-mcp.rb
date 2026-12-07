class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.2.1/wechat_mcp-0.2.1.tar.gz"
  sha256 "217cac5ce1c218f38ff47d9efaa31dcc33370488d858483e7697ecda7ca76ac4"
  license "GPL-3.0-or-later"

  depends_on :macos
  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    ENV["PIP_DISABLE_PIP_VERSION_CHECK"] = "1"
    system venv/"bin/pip", "install", "--no-cache-dir", "--prefer-binary", ".[media]"
    bin.install_symlink venv/"bin/wechat-mcp"
  end

  def caveats
    <<~EOS
      Grant Full Disk Access to your terminal or IDE in System Settings > Privacy & Security.
      For WeChat 4.1/4.2 LLDB key extraction, run once:
        sudo DevToolsSecurity -enable
        sudo dscl . append /Groups/_developer GroupMembership "$(whoami)"

      Get started:
        wechat-mcp doctor
        wechat-mcp info
        wechat-mcp upgrade --check
    EOS
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/wechat-mcp --version")
    assert_match "doctor", shell_output("#{bin}/wechat-mcp --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
