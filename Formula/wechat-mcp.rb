class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.6.0/popcornnn_wechat_mcp-0.6.0.tar.gz"
  sha256 "cd12a99b5b8ee0f63cbda4491a6139259e4ccc53dc51f3f516f30fc883dfa92f"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "2f106be00cc2d15d48cfe2aac066f6244d3c90eb2b30fdb087abe9c0e5f391df"
    sha256 arm64_sequoia: "79340e603391206334d8b22c13c6464397f1ab953a75a97cdd43dbbd3ada869f"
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
    assert_match "0.6.0", shell_output("#{bin}/wechat-mcp --version")
    assert_match "0.6.0", shell_output("#{bin}/popcornnn-wechat-mcp --version")
    assert_match "daemon", shell_output("#{bin}/wechat-mcp --help")
    assert_match "open-loops", shell_output("#{bin}/wechat-mcp --help")
    assert_match "send-queue", shell_output("#{bin}/wechat-mcp --help")
    assert_match "--files", shell_output("#{bin}/wechat-mcp index --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
