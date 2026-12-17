require "nvchad.options"

-- add yours here!
vim.g.maplocalleader = "\\" -- same as LazyVim

-- live popup suggestions for : commands (Neovim 0.12 wildtrigger in autocmds.lua)
vim.o.wildmode = "noselect:lastused,full"
vim.o.wildoptions = "pum,tagfile,fuzzy"

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
