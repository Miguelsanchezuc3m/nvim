-- ============================================================
-- Opciones básicas
-- ============================================================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.scrolloff = 8
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- ============================================================
-- Tecla líder y atajos
-- ============================================================

vim.g.mapleader = " "

-- Guardar
vim.keymap.set("n", "<leader>w", ":w<CR>", {
  desc = "Guardar archivo"
})

-- Salir
vim.keymap.set("n", "<leader>q", ":q<CR>", {
  desc = "Cerrar ventana"
})

-- Quitar resaltado de búsqueda
vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>")

-- Navegación entre ventanas
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Markdown preview
vim.keymap.set("n", "<leader>mp", ":MarkdownPreview<CR>", {
  desc = "Markdown preview"
})

vim.keymap.set("n", "<leader>ms", ":MarkdownPreviewStop<CR>", {
  desc = "Cerrar markdown preview"
})

-- ============================================================
-- Gestor de plugins: lazy.nvim
-- ============================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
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
  -- ============================================================

{
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,

    config = function()
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },

  { "rose-pine/neovim", name = "rose-pine" },

  { "folke/tokyonight.nvim" },

  { "projekt0n/github-nvim-theme" },

  {
    "ellisonleao/gruvbox.nvim",

    config = function()
      require("gruvbox").setup({
        contrast = "soft",
      })
    end,
  },

  {
    "sainnhe/everforest",

    config = function()
      vim.g.everforest_background = "soft"
    end,
  },

  -- ============================================================
  -- Markdown
  -- ============================================================

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },

    config = function()
      require("render-markdown").setup({})
    end,
  },

  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },

    build = function()
      vim.fn.system(
        "cd "
          .. vim.fn.stdpath("data")
          .. "/lazy/markdown-preview.nvim/app && npm install"
      )
    end,
  },

  -- ============================================================
  -- Interfaz
  -- ============================================================

  -- Which-key
  {
    "folke/which-key.nvim",

    config = function()
      require("which-key").setup({})
    end,
  },

  -- Zen mode
  {
    "folke/zen-mode.nvim",

    config = function()
      require("zen-mode").setup({})

      vim.keymap.set("n", "<leader>z", ":ZenMode<CR>", {
        desc = "Modo zen"
      })
    end,
  },

  -- Barra inferior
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

  -- ============================================================
  -- Bufferline (pestañas)
  -- ============================================================

  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",

    config = function()
      require("bufferline").setup({})

      vim.keymap.set(
        "n",
        "<leader><Right>",
        "<cmd>BufferLineCycleNext<cr>",
        {
          desc = "Siguiente pestaña"
        }
      )

      vim.keymap.set(
        "n",
        "<leader><Left>",
        "<cmd>BufferLineCyclePrev<cr>",
        {
          desc = "Pestaña anterior"
        }
      )
    end,
  },

  -- ============================================================
  -- Telescope
  -- ============================================================

  {
    "nvim-telescope/telescope.nvim",

    dependencies = {
      "nvim-lua/plenary.nvim"
    },

    config = function()
      require("telescope").setup({})

      local builtin = require("telescope.builtin")

      vim.keymap.set("n", "<leader>ff", builtin.find_files, {
        desc = "Buscar archivos"
      })

      vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
        desc = "Buscar texto"
      })

      vim.keymap.set("n", "<leader>fb", builtin.buffers, {
        desc = "Buffers abiertos"
      })
    end,
  },

  -- ============================================================
  -- Neo-tree
  -- ============================================================

  {
    "nvim-neo-tree/neo-tree.nvim",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },

    config = function()
      require("neo-tree").setup({})

      vim.keymap.set("n", "<leader>e", function()
        require("neo-tree.command").execute({ toggle = true })
      end, {
        desc = "Explorador de archivos"
      })
    end,
  },

  -- ============================================================
  -- Líneas de indentación
  -- ============================================================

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
