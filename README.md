# Homebrew tap

**English** · [简体中文](README.zh-CN.md)

Personal installation source for macOS apps and CLI/MCP tools:

- **Apps (Casks):** [Port Tools](https://github.com/Popcornnnnnnnn/port-tools) (`port-tools`), [WordTail](https://github.com/Popcornnnnnnnn/word-tail) (`wordtail`)
- **CLI / MCP tools (Formulae):** [linkget](https://github.com/Popcornnnnnnnn/linkget), [feishu-grab](https://github.com/Popcornnnnnnnn/feishu-doc-grabber), [chatvault-mcp](https://github.com/Popcornnnnnnnn/chatvault-mcp)

## Install with your AI agent

Let **Claude Code, Codex, Cursor, or any coding agent** trust this tap, install whichever apps/tools you pick, and handle any post-install permissions or MCP wiring:

```text
Inspect https://github.com/Popcornnnnnnnn/homebrew-tap, ask me which packages I want (`port-tools`, `wordtail`, `linkget`, `feishu-grab`, `chatvault-mcp`), trust Popcornnnnnnnn/tap, install my selections via Homebrew, and run each tool's setup/doctor check.
```

<details>
<summary><strong>Manual Homebrew commands (install, update &amp; remove)</strong></summary>

## Install

On Homebrew 7.0+, trust this third-party tap once before installing new formulae or casks (or trust individual packages when prompted):

```sh
brew trust Popcornnnnnnnn/tap
```

### Apps

```sh
brew install --cask Popcornnnnnnnn/tap/port-tools
brew install --cask Popcornnnnnnnn/tap/wordtail
```

Both apps include built-in in-app automatic update checks (Sparkle for Port Tools; signed GitHub Release updater for WordTail).

### linkget

```sh
brew install Popcornnnnnnnn/tap/linkget
linkget
```

macOS only. Homebrew installs Python, gallery-dl, yt-dlp, ffmpeg and Deno.

### feishu-grab

```sh
brew install Popcornnnnnnnn/tap/feishu-grab
feishu-grab
```

macOS only. Homebrew installs Node.js, the manual page, shell completions, `feishu-grab`, `feishu-grab-mcp`, and `feishu-chrome`.

### chatvault-mcp

```sh
brew install Popcornnnnnnnn/tap/chatvault-mcp
chatvault-mcp info
```

macOS only. Homebrew installs Python 3.12 and `chatvault-mcp`. This tap checks for new releases every three hours and publishes them after an install test passes.

## Update

All three CLI tools support built-in daily update checks and one-command upgrades:

```sh
linkget upgrade
feishu-grab upgrade
chatvault-mcp upgrade
```

Or via Homebrew:

```sh
brew update
brew upgrade --cask port-tools wordtail
brew upgrade linkget gallery-dl yt-dlp ffmpeg deno feishu-grab chatvault-mcp
```

## Remove

```sh
brew uninstall --cask port-tools wordtail
brew uninstall linkget feishu-grab chatvault-mcp
```

For `linkget`: downloads, Photos items and local account data are retained. Photos originals may be referenced by your library; do not delete them just to uninstall. See [data retention and removal](https://github.com/Popcornnnnnnnn/linkget/blob/main/docs/INSTALL.md).

</details>


<!-- workspace-maintenance:start -->
## 维护与问题入口

代码与必要文档沿用 [GitHub 仓库](https://github.com/Popcornnnnnnnn/homebrew-tap)；需跟进的问题统一从 [Issues](https://github.com/Popcornnnnnnnn/homebrew-tap/issues) 接续，先查重，再记录进展与完成条件。
项目功能与验收沿用已有记录。
<!-- workspace-maintenance:end -->
