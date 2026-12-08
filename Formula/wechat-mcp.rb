class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.5.0/popcornnn_wechat_mcp-0.5.0.tar.gz"
  sha256 "5fb612b0c3ab8fed811ce9235166fa6028b99e57326a25b680cdc1edea8eda7e"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "1cab64ae98b021917fefaeb4dd1f93e1a9763232b52b3b85a92a8d73b1d05912"
    sha256 arm64_sequoia: "718fadfe39943d4bc73d599c2d7ac4f116e03267b739dc75713bc6eaf4b0e9b2"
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
    assert_match "0.5.0", shell_output("#{bin}/wechat-mcp --version")
    assert_match "0.5.0", shell_output("#{bin}/popcornnn-wechat-mcp --version")
    assert_match "daemon", shell_output("#{bin}/wechat-mcp --help")
    assert_match "send-queue", shell_output("#{bin}/wechat-mcp --help")
    assert_match "--chats", shell_output("#{bin}/wechat-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
