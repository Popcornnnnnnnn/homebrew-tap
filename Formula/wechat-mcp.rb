class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.2.2/wechat_mcp-0.2.2.tar.gz"
  sha256 "121bef761a65d4fb07aaafcdb1ebb714128ae11395d4d9c9aef91e5c1439b94a"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "2250bad1cc50a2413f299886f5977e00820d509a876e006623dc87833310280e"
    sha256 arm64_sequoia: "9941b521675c77c2393c6494bdc55a14f07d25a0e51027e4ca3c10d23227c0c7"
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
    assert_match "0.2.2", shell_output("#{bin}/wechat-mcp --version")
    assert_match "setup", shell_output("#{bin}/wechat-mcp --help")
    assert_match "demo", shell_output("#{bin}/wechat-mcp --help")
    assert_match "ok", shell_output("#{libexec}/venv/bin/python -c 'import pilk; print(\"ok\")'")
  end
end
