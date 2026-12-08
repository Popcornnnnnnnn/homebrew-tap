class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.4.1/popcornnn_wechat_mcp-0.4.1.tar.gz"
  sha256 "0c7433cdbbc8e77e33e430e275de84e3a698b9b8d05e78cf3112b62eda59bca5"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "86c60e78b52f3fe5069e9d45cbe7ad2d28c8cfd94825f9dba411e6fb26cd8557"
    sha256 arm64_sequoia: "ccfadf93271f4f9068dadef06df4b5045b5cd24544d67db82dede4b02c6ae11f"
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
    assert_match "0.4.1", shell_output("#{bin}/wechat-mcp --version")
    assert_match "0.4.1", shell_output("#{bin}/popcornnn-wechat-mcp --version")
    assert_match "send-queue", shell_output("#{bin}/wechat-mcp --help")
    assert_match "--chats", shell_output("#{bin}/wechat-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
