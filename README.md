# Claude Image Link

Make pasted images clickable in Claude Code.

## Installation

### Option 1: Plugin Command (Recommended)
```bash
/plugin marketplace add https://github.com/42dot/claude-image-link
/plugin install image-link
```

### Option 2: Manual Install
```bash
git clone https://github.com/42dot/claude-image-link.git
cd claude-image-link
./install.sh
```

## Usage

1. Paste an image into Claude Code (Cmd+V)
2. Claude shows: `Uploaded image: /tmp/claude_img_xxx.png`
3. **Cmd+click** the path to open in Preview

## Features

- Saves pasted images to `/tmp/`
- Provides clickable paths (Cmd+click in iTerm2)
- macOS notification on image attach
- Zero dependencies (Python standard library only)

## How It Works

```
You paste image → Hook saves to /tmp/ → Claude shows path → You Cmd+click
```

## Plugin Structure

```
.claude-plugin/
├── marketplace.json    # Marketplace metadata
├── plugin.json         # Plugin configuration
hooks/
└── userpromptsubmit.py # Main hook
```

## Requirements

- macOS
- Python 3.6+
- Claude Code CLI

## License

MIT
