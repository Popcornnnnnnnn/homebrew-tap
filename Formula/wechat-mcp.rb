class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.5.1/popcornnn_wechat_mcp-0.5.1.tar.gz"
  sha256 "b841852770dfddd8f9ed658cca6dc913e2bd3038499fbcc1f37d78915e128385"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "4da41c26b4e4409c41f59366091342baa69d09d03ab5fff9b4130454f1a82465"
    sha256 arm64_sequoia: "9d720fbdea861089e3b665cd58529370d6283f485db4ba75d8d722e173a7f6e8"
  end

  depends_on :macos
  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    ENV["PIP_DISABLE_PIP_VERSION_CHECK"] = "1"
    system venv/"bin/pip", "install", "--no-cache-dir", "--prefer-binary", ".[media]"
    bin.install_symlink venv/"bin/wechat-mcp"
    bin.install_symlink venv/"bin/popcornnn-wechat-mcp"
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
    assert_match "0.5.1", shell_output("#{bin}/wechat-mcp --version")
    assert_match "0.5.1", shell_output("#{bin}/popcornnn-wechat-mcp --version")
    assert_match "daemon", shell_output("#{bin}/wechat-mcp --help")
    assert_match "send-queue", shell_output("#{bin}/wechat-mcp --help")
    assert_match "--chats", shell_output("#{bin}/wechat-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
