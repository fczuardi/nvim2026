--[[
Zuardi's neovim config (Dec 2025)
based on Zuardi's neovim config (Apr 2025) https://github.com/fczuardi/nvim2025/blob/main/init.lua
based on Zuardi's neovim config (May 2024) https://github.com/fczuardi/nvim-stuff


New year, new config, it's time to show Omarchy what a good nvim looks like!
]]


-- ESSENTIAL --

-- <space> as the leader key
-- NOTE: Must happen before plugins are loaded
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- leader w = [w]rite
vim.keymap.set('n', '<leader>w', '<cmd>write<cr>')

-- spaces for identing
vim.opt.expandtab = true

-- display trailing spaces, nbsp and tab chars
vim.opt.list = true

-- case insensitive search unless the search has capital letters
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

---------------------------------------------------------------------------------------------------

-- BASIC --

-- leader q = quit
vim.keymap.set('n', '<leader>q', '<cmd>quit<cr>')

-- leader wq = write and quit
vim.keymap.set('n', '<leader>wq', '<cmd>write<cr><cmd>quit<cr>')

-- clear search higlight on pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- default tab size
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
  -- YES Tim Pope! even for Markdown!
  -- see https://www.reddit.com/r/neovim/comments/z2lhyz/comment/ixjb7je/
  -- and :help ft-markdown-plugin
vim.g.markdown_recommended_style = 0

-- show color column
vim.opt.colorcolumn = { 100 }

-- show line numbers
vim.opt.number = true

---------------------------------------------------------------------------------------------------

-- PLUGINS --

local plugins = {
  -- Theme: Catppuccin
  { "catppuccin/nvim", name = "colorscheme:catppuccin",
    config = function() vim.cmd.colorscheme('catppuccin-frappe') end, -- default colorscheme
  },

  -- Focus mode
  {
    "cdmill/focus.nvim",
    cmd = { "Focus", "Zen", "Narrow" },
    opts = {
      auto_zen = true
    }
  },

  -- Comment / uncomment
  -- on visual mode gc or gb
  {
      'numToStr/Comment.nvim',
      opts = {
          -- add any options here
      }
  },

}

-- plugin manager bootstrap (lazy.nvim)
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
require('lazy').setup(plugins)
