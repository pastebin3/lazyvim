-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
-- persistant default colorscheme
-- vim.cmd("colorscheme ")
-- vim.cmd("colorscheme carbonfox")
-- vim.cmd("colorscheme tokyonight-storm")

-- Disable swap files (optional)
vim.opt.swapfile = false

-- Or keep them but in a central location
vim.opt.directory = vim.fn.stdpath("cache") .. "/swap//"
