-- ============================================================
-- Opciones básicas
-- ============================================================

vim.opt.number = true          -- números de línea
vim.opt.relativenumber = true  -- números relativos
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.wrap = true
vim.opt.linebreak = true       -- wrap en palabras enteras
vim.opt.scrolloff = 8          -- margen al hacer scroll
vim.opt.cursorline = true      -- resalta la línea actual
vim.opt.termguicolors = true   -- colores 24-bit, necesario para temas
vim.opt.signcolumn = "yes"     -- columna izquierda fija (evita que el texto salte)
vim.opt.mouse = "a"            -- mouse en todos los modos
vim.opt.clipboard = "unnamedplus"  -- Copiar en el clipboard con y
-- ============================================================
-- Tecla líder y atajos
-- ============================================================

vim.g.mapleader = " "

-- Guardar con Space + w
vim.keymap.set("n", "<leader>w", ":Guardar<CR>")

-- Salir con Space + q
vim.keymap.set("n", "<leader>q", ":Cerrar<CR>")

-- Quitar el resaltado de búsqueda al pulsar Escape
vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>")

-- Moverse entre ventanas divididas con Ctrl + hjkl
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Markdown preview: Space + mp para abrir, Space + ms para cerrar
vim.keymap.set("n", "<leader>mp", ":MarkdownPreview<CR>")
vim.keymap.set("n", "<leader>ms", ":MarkdownPreviewStop<CR>")

-- ============================================================
-- Gestor de plugins: lazy.nvim
-- ============================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  -- ============================================================
  -- Temas
  -- Cambia el activo modificando vim.cmd.colorscheme abajo
  -- O pruébalos con :colorscheme nombre
  -- ============================================================

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("catppuccin-mocha") -- ACTIVO
      -- :colorscheme catppuccin-latte      (claro)
      -- :colorscheme catppuccin-frappe     (oscuro suave)
      -- :colorscheme catppuccin-macchiato
      -- :colorscheme catppuccin-mocha      (oscuro)
    end,
  },

  -- :colorscheme rose-pine
  -- :colorscheme rose-pine-moon
  -- :colorscheme rose-pine-dawn  (claro)
  { "rose-pine/neovim", name = "rose-pine" },

  -- :colorscheme tokyonight
  -- :colorscheme tokyonight-night
  -- :colorscheme tokyonight-storm
  -- :colorscheme tokyonight-day  (claro)
  { "folke/tokyonight.nvim" },

  -- :colorscheme github_dark
  -- :colorscheme github_dark_dimmed
  -- :colorscheme github_light
  { "projekt0n/github-nvim-theme" },

  -- :colorscheme gruvbox  (gris/marrón cálido)
  {
    "ellisonleao/gruvbox.nvim",
    config = function()
      require("gruvbox").setup({
        contrast = "soft",
      })
    end,
  },

  -- :colorscheme everforest  (verde/gris, muy suave para la vista)
  {
    "sainnhe/everforest",
    config = function()
      vim.g.everforest_background = "soft"
    end,
  },

  -- ============================================================
  -- Markdown
  -- ============================================================

  -- Renderizado en el buffer (se activa solo al abrir un .md)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    config = function()
      require("render-markdown").setup({})
    end,
  },

  -- Preview en el navegador: :MarkdownPreview y :MarkdownPreviewStop
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn.system("cd " .. vim.fn.stdpath("data") .. "/lazy/markdown-preview.nvim/app && npm install")
    end,
  },

  -- ============================================================
  -- Interfaz
  -- ============================================================

  -- Muestra atajos disponibles al pulsar Space
  {
    "folke/which-key.nvim",
    config = function()
      require("which-key").setup({})
    end,
  },

  -- Modo escritura zen, oculta todo excepto el texto
  {
    "folke/zen-mode.nvim",
    config = function()
      require("zen-mode").setup({})
      vim.keymap.set("n", "<leader>z", ":ZenMode<CR>")
    end,
  },

  -- Barra de estado en la parte inferior
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
        },
      })
    end,
  },

  -- Buscador de ficheros y contenido
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({})

      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files)  -- buscar ficheros por nombre
      vim.keymap.set("n", "<leader>fg", builtin.live_grep)   -- buscar texto en ficheros (requiere ripgrep)
      vim.keymap.set("n", "<leader>fb", builtin.buffers)     -- ver ficheros abiertos
    end,
  },

  -- Explorador de ficheros
  {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({})
      vim.keymap.set("n", "<leader>e", ":Neotree <CR>")
    end,
  },

  -- Líneas de indentación
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("ibl").setup({
        indent = {
          char = "│",
        },
        scope = {
          enabled = true,
        },
      })
    end,
  },

})
