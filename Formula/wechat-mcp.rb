class WechatMcp < Formula
  desc "Unified macOS WeChat MCP server, SQLCipher 4 decryptor, and history service"
  homepage "https://github.com/Popcornnnnnnnn/wechat-mcp"
  url "https://github.com/Popcornnnnnnnn/wechat-mcp/releases/download/v0.1.3/wechat_mcp-0.1.3.tar.gz"
  sha256 "81a6657bf23cae42a6a475ec14fd50aa41e13863733da4cf4c5592033f55ea92"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://ghcr.io/v2/popcornnnnnnnn/tap"
    rebuild 1
    manifest_sha256 "f9186c3d6b3a1ff7d67c74eff4c8e73defc1704bc6623d72614f0cb8021e7778"
    sha256 arm64_sequoia: "b63fa0de3e93d5d3a6100b55d24bad1679edfb6eae1b015b5b9ab07be146d2e2"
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
    assert_match "0.1.3", shell_output("#{bin}/wechat-mcp --version")
    assert_match "upgrade", shell_output("#{bin}/wechat-mcp --help")
  end
end
