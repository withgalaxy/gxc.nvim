# gxc.nvim

Neovim plugin for Galaxy `.gxc` files with LSP, syntax highlighting, and more.

## Features

- **Syntax Highlighting**: Frontmatter (Go), HTML, CSS, JavaScript, WASM DOM API
- **LSP Support**: Auto-completion, diagnostics, hover, go-to-definition
- **Navigation**: Jump to frontmatter, template, script, style sections
- **Auto-configuration**: LSP starts automatically on `.gxc` files

## Prerequisites

1. Install Galaxy CLI:
```bash
go install github.com/withgalaxy/galaxy/cmd/galaxy@latest
```

2. Ensure `galaxy` is in PATH:
```bash
which galaxy
```

3. Install `nvim-lspconfig`

## Installation

### lazy.nvim

```lua
{
  'withgalaxy/gxc.nvim',
  dependencies = { 'neovim/nvim-lspconfig' },
}
```

### vim-plug

```vim
Plug 'neovim/nvim-lspconfig'
Plug 'withgalaxy/gxc.nvim'
```

### packer.nvim

```lua
use {
  'withgalaxy/gxc.nvim',
  requires = { 'neovim/nvim-lspconfig' },
}
```

That's it! LSP will auto-start on `.gxc` files.

## Configuration (Optional)

Customize in your `init.lua`:

```lua
require('gxc').setup({
  -- Custom galaxy binary path (if not in PATH)
  lsp_cmd = { "/path/to/galaxy", "lsp-server", "--stdio" },

  -- Disable auto-start LSP
  auto_start_lsp = false,

  -- Custom keybindings
  keybindings = {
    enabled = true,
    frontmatter = "<leader>gf",  -- Jump to frontmatter
    template = "<leader>gt",      -- Jump to template
    script = "<leader>gs",        -- Jump to script
    style = "<leader>gy",         -- Jump to style
  },

  -- Filetype settings
  settings = {
    tabstop = 2,
    shiftwidth = 2,
    expandtab = true,
    commentstring = "// %s",
  },
})
```

### Default Keybindings

| Key | Action |
|-----|--------|
| `<leader>gf` | Jump to frontmatter |
| `<leader>gt` | Jump to template |
| `<leader>gs` | Jump to script tag |
| `<leader>gy` | Jump to style tag |



## Syntax Highlighting Features

The included syntax file provides:

- **Frontmatter**: Full Go syntax highlighting between `---` markers
- **Galaxy API**: Highlighting for `Galaxy.Redirect()`, `Galaxy.Locals`, `Galaxy.Params`
- **WASM DOM API**: Highlighting for wasmdom functions like `GetElementById`, `Fetch`, etc.
- **Directives**: `galaxy:if`, `galaxy:for`, `galaxy:else`, `galaxy:elsif`
- **Interpolation**: Variables in `{curly braces}` throughout the template
- **Script tags**: Go/WASM code in `<script>` tags
- **Style tags**: CSS in `<style>` tags
- **HTML**: Full HTML syntax support in template section

## Troubleshooting

### LSP not starting

1. Check if galaxy is installed and in PATH:
```bash
which galaxy
galaxy lsp-server --help
```

2. Check LSP logs in Neovim:
```vim
:LspLog
```

3. Verify file type is set correctly:
```vim
:set filetype?
```

### No completions or diagnostics

1. Ensure LSP client is attached:
```vim
:LspInfo
```

2. Check if the LSP server is running:
```vim
:lua print(vim.inspect(vim.lsp.get_active_clients()))
```

### Custom galaxy binary path

Specify in plugin setup:

```lua
require('gxc').setup({
  lsp_cmd = { "/full/path/to/galaxy", "lsp-server", "--stdio" },
})
```

### No syntax highlighting

1. Verify filetype is detected:
```vim
:set filetype?
```

2. Check if syntax file is loaded:
```vim
:scriptnames | grep gxc
```

3. Reload syntax manually:
```vim
:set syntax=gxc
```

## Example GXC File

```gxc
---
var title = "Hello World"
var items = []string{"A", "B", "C"}
---
<h1>{title}</h1>
<ul>
  <li galaxy:for={item in items}>{item}</li>
</ul>

<style scoped>
h1 { color: blue; }
</style>

<script>
// WASM code
import "github.com/withgalaxy/galaxy/pkg/wasmdom"

func handleClick() {
  elem := wasmdom.GetElementById("myButton")
  wasmdom.SetTextContent(elem, "Clicked!")
}
</script>
```

## Resources

- [Galaxy Framework](https://github.com/withgalaxy/galaxy)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)

## License

MIT
