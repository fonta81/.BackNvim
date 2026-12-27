# .BackNvim

Personal configuration for [Neovim](https://neovim.io/) based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Project Structure

This configuration uses a modular approach, splitting core settings and plugin specifications into specific files within the `lua/` directory. The main `init.lua` loads `lua/config/lazy.lua`, which bootstraps `lazy.nvim` and imports LazyVim along with the custom modules to keep the configuration organized and maintainable.

### Repository Tree

```text
.
├── init.lua
├── lazy-lock.json
├── lazyvim.json
├── stylua.toml
├── .gitignore
├── .neoconf.json
├── lua/
│   ├── config/
│   │   ├── lazy.lua
│   │   ├── options.lua
│   │   ├── keymaps.lua
│   │   └── autocmds.lua
│   └── plugins/
│       ├── aesthetics.lua
│       ├── dashboard.lua
│       ├── theme.lua
│       └── tools.lua
├── README.md
└── LICENSE
```

## Credits

This project utilizes the modular structure and configuration management approach provided by **[LazyVim](https://github.com/LazyVim/LazyVim)** and **[lazy.nvim](https://github.com/folke/lazy.nvim)**. Special thanks to the LazyVim project for the framework and design principles that enable this modular setup.

## Installation

### Requirements

- [Neovim](https://neovim.io/) >= 0.11.2 built with LuaJIT
- Git >= 2.19.0
- A C compiler for `nvim-treesitter` (see [requirements](https://github.com/nvim-treesitter/nvim-treesitter#requirements))

### Setup

1. If you already have a Neovim configuration, back it up:

   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```

2. Clone this repository:

   ```bash
   git clone https://github.com/fonta81/.BackNvim.git ~/.config/nvim
   ```

3. Start Neovim; `lazy.nvim` will install the plugins automatically:

   ```bash
   nvim
   ```

4. Restore the plugin versions pinned in `lazy-lock.json`:

   ```vim
   :Lazy restore
   ```

---

## 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.
