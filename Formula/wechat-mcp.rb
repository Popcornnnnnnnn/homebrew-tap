class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.2.0/wechat_mcp-0.2.0.tar.gz"
  sha256 "f9446a6b89a3aa4a70d018d10688fb49df232db3d2981fa13b6ad35d4922f1aa"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "d7bfc844257ec866b2719696f9d9b05b50b6ced5bd37a56d169e01a399ff9fb6"
    sha256 arm64_sequoia: "404a4a4588823ba1d226624311549729baa91d4dc5cbf4dc81ce3c1c22f64af3"
  end

  depends_on :macos
  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    ENV["PIP_DISABLE_PIP_VERSION_CHECK"] = "1"
    system venv/"bin/pip", "install", "--no-cache-dir", "--prefer-binary", "."
    bin.install_symlink venv/"bin/wechat-mcp"
  end

  def caveats
    <<~EOS
      Grant Full Disk Access to your terminal or IDE in System Settings > Privacy & Security.
      For WeChat 4.1/4.2 LLDB key extraction, run once:
        sudo DevToolsSecurity -enable
        sudo dscl . append /Groups/_developer GroupMembership "$(whoami)"

      Get started:
        wechat-mcp info
        wechat-mcp upgrade --check
    EOS
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/wechat-mcp --version")
    assert_match "upgrade", shell_output("#{bin}/wechat-mcp --help")
  end
end
