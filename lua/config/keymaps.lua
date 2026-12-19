-- Se usa jk para salir del modo insert
vim.keymap.set("i", "jk", "<Esc>", { desc = "Salir de Modo Edición" })

-- NOTE: atajos de codium y vscode

if vim.g.vscode then
  local vscode = require("vscode")

  -- Se usa la , como leader en vscode
  vim.g.mapleader = ","
  vim.g.maplocalleader = ","

  -- atajos personalizados
  vim.keymap.set("n", "<leader>e", function()
    vscode.action("workbench.action.toggleSidebarVisibility")
  end, { desc = "Alternar barra lateral" })

  vim.keymap.set("n", "<leader>bd", function()
    vscode.action("workbench.action.closeActiveEditor")
  end, { desc = "Cerrar editor activo" })

  vim.keymap.set("n", "<leader>bo", function()
    vscode.action("workbench.action.closeOtherEditors")
  end, { desc = "Cerrar otros editores" })

  vim.keymap.set("n", "<leader>wo", function()
    vscode.action("workbench.action.closeEditorsInOtherGroups")
    vscode.action("workbench.action.focusActiveEditorGroup")
  end, { desc = "Cerrar otras ventanas (grupos)" })

  vim.keymap.set("n", "<leader>qq", function()
    vscode.action("workbench.action.quit")
  end, { desc = "Cerrar VS Code" })
end

-- NOTE: Atajos de nvim:

if not vim.g.vscode then
  -- NOTE: programas TUI
  require("which-key").add({ "<leader>a", group = "+applications" }) -- Se nombra el grupo de atajos

  vim.keymap.set("n", "<leader>ay", function()
    Snacks.terminal.open("yazi", {
      win = {
        position = "right",
        width = 0.4,
        height = 0.9,
        border = "rounded",
      },
    })
  end, { desc = "abrir terminal de yazi" })

  vim.keymap.set("n", "<leader>ac", function()
    Snacks.terminal.open("opencode", {
      win = {
        position = "right",
        width = 0.4,
        height = 0.9,
        border = "rounded",
      },
    })
  end, { desc = "abrir terminal de opencode" })

  vim.keymap.set("n", "<leader>ac", function()
    Snacks.terminal.open("copilot", {
      win = {
        position = "right",
        width = 0.4,
        height = 0.9,
        border = "rounded",
      },
    })
  end, { desc = "abrir terminal de opencode" })
  -- NOTE: Atajos para LazyVim

  -- Se eliminan atajos que generen conflictos:
  vim.keymap.del("n", "<leader>l")

  require("which-key").add({ "<leader>l", group = "+lazy" }) -- Se nombra el grupo de atajos
  vim.keymap.set("n", "<leader>le", "<cmd>LazyExtras<cr>", { desc = "Abre lazy Extras" })
  vim.keymap.set("n", "<leader>ll", "<cmd>Lazy<cr>", { desc = "Abre el menu lazy" })
end

-- NOTE: atajos generales

if not vim.g.vscode then -- codium (vscode) omite la linea problematica
  require("which-key").add({ "<leader>D", group = "+everything" }) -- Se nombra el grupo de atajos
end

vim.keymap.set("n", "<leader>Dy", "<cmd>%y<cr>", { desc = "copy everything" })
vim.keymap.set("n", "<leader>Dd", "<cmd>%d<cr>", { desc = "delete everything" })
vim.keymap.set("n", "<leader>Ds", "<cmd>delmarks!<cr>", { desc = "delete everything" })
