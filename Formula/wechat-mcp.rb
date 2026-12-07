class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.2.3/wechat_mcp-0.2.3.tar.gz"
  sha256 "c53541ddec2e10a4e844f718661e990c981e239e4e2cba8fbea8731c7f8ecede"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "ec35f6d89e38244e4e0f3adb5ca59c51878047b85d5eacccba45af62274169b8"
    sha256 arm64_sequoia: "796a0690b353d4b1d9e0f6648e9a100eeee30b66b6bee8e2ac72b5ba6f8d99d6"
  end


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
        wechat-mcp setup
        wechat-mcp demo
        wechat-mcp info
        wechat-mcp upgrade --check
    EOS
  end

  test do
    assert_match "0.2.3", shell_output("#{bin}/wechat-mcp --version")
    assert_match "send-queue", shell_output("#{bin}/wechat-mcp --help")
    assert_match "setup", shell_output("#{bin}/wechat-mcp --help")
    assert_match "demo", shell_output("#{bin}/wechat-mcp --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
