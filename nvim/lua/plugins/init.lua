vim.g.mapleader = ' ' -- Make sure to set `mapleader` before lazy so your mappings are correct

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    { "folke/which-key.nvim", lazy = true },
    { "ellisonleao/gruvbox.nvim", priority = 1000 , config = true },
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown", "rmd" },
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
        keys = {
            { "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
        },
    },
    { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
    { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" } },
    { 'akinsho/bufferline.nvim', version = "*", dependencies = 'nvim-tree/nvim-web-devicons'},
    { 'nvim-telescope/telescope.nvim', branch = 'master', dependencies = { 'nvim-lua/plenary.nvim' } },
    { 'hrsh7th/nvim-cmp' },
    { 'neovim/nvim-lspconfig' },
    { 'simrat39/rust-tools.nvim' },
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/cmp-nvim-lua' },
    { 'hrsh7th/cmp-nvim-lsp-signature-help' },
    { 'hrsh7th/cmp-buffer' },
    { 'hrsh7th/cmp-path' },
    { 'hrsh7th/cmp-cmdline' },
    { 'hrsh7th/cmp-vsnip' },
    { 'hrsh7th/vim-vsnip' },
    { 'nvim-lua/plenary.nvim' },
    { 'mfussenegger/nvim-dap' },
    { 'github/copilot.vim' },
    { 'tpope/vim-fugitive' },

})
