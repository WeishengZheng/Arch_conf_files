-- ========================================================================== --
-- 1. CONFIGURACIÓN BÁSICA
-- ========================================================================== --
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.mouse = 'a'
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.guicursor = "n-v-c-i:block"
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Mapeos
vim.keymap.set('i', 'jj', '<Esc>')

-- ========================================================================== --
-- 2. INSTALACIÓN DE PLUGINS (LAZY.NVIM)
-- ========================================================================== --
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Estética
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" } },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
  { "echasnovski/mini.animate", version = false },

  -- LSP y Autocompletado
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "L3MON4D3/LuaSnip" },
  { "saadparwaiz1/cmp_luasnip" },
})

-- ========================================================================== -- 3. CONFIGURACIÓN DE UI Y TEMAS ========================================================================== --

-- Catppuccin
require("catppuccin").setup({
    flavour = "mocha",
    transparent_background = false,
})
vim.cmd.colorscheme "catppuccin"

-- Barra de estado
require('lualine').setup({ options = { theme = 'catppuccin' } })

-- Explorador de archivos
require("nvim-tree").setup()
vim.keymap.set('n', '<C-n>', ':NvimTreeToggle<CR>')

-- Animación del cursor (Corregido 'total')
local animate = require('mini.animate')
animate.setup({
  cursor = {
    enable = true,
    timing = animate.gen_timing.linear({ duration = 150, unit = 'total' }), 
  },
  scroll = { enable = true },
})

-- Configuración Neovide
if vim.g.neovide then
    vim.g.neovide_cursor_vfx_mode = "magic"
    vim.g.neovide_cursor_vfx_opacity = 200.0
    vim.g.neovide_cursor_animation_length = 0.13
end

--Check if we are NOT in Hyprland
if os.getenv("HYPERLAND_INSTANCE_SIGNATURE") == nil then
	vim.cmd("colors vim")
	vim.opt.termguicolors = false
else
	vim.opt.termguicolors = true
	vim.cmd("color catppuccin")
end

-- ========================================================================== --
-- 4. CONFIGURACIÓN LSP (CEREBRO)
-- ========================================================================== --

-- Inicializar Mason
require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = { "lua_ls", "pyright" } 
})

-- Configurar Autocompletado (CMP)
local cmp = require("cmp")
cmp.setup({
    snippet = {
        expand = function(args) require('luasnip').lsp_expand(args.body) end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<Tab>'] = cmp.mapping.select_next_item(),
        ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
    }),
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
    })
})

-- CONECTAR SERVIDORES (Corregido para evitar el error nil)
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Este bloque asegura que no intente configurar los handlers si el plugin no cargó
local ok, m_lspconfig = pcall(require, "mason-lspconfig")
if ok then
    m_lspconfig.setup({
        function (server_name)
            require("lspconfig")[server_name].setup({
                capabilities = capabilities,
            })
        end,
    })
end

-- Atajos LSP
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "Ir a definición" })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = "Info" })
