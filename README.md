# .BackNvim

Personal configuration for [Neovim](https://neovim.io/) based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Project Structure
This configuration uses a modular approach, splitting core settings and plugin specifications into specific files within the `lua/` directory. The main `init.lua` loads `lua/config/lazy.lua`, which bootstraps `lazy.nvim` and imports LazyVim along with the custom modules to keep the configuration organized and maintainable.

### Included Modules
- `init.lua`
- `lua/config/lazy.lua`
- `lua/config/options.lua`
- `lua/config/keymaps.lua`
- `lua/config/autocmds.lua`
- `lua/plugins/example.lua`

## Credits
This project utilizes the modular structure and configuration management approach provided by **[LazyVim](https://github.com/LazyVim/LazyVim)** and **[lazy.nvim](https://github.com/folke/lazy.nvim)**. Special thanks to the LazyVim project for the framework and design principles that enable this modular setup.

## Installation
Ensure you have Neovim installed. Copy the contents of this repository to your `~/.config/nvim/` directory.

```bash
cp -r . ~/.config/nvim/
```

---

## 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.
