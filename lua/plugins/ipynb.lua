-- Native Jupyter notebook support: renders cells and saved outputs directly in
-- Neovim, with an optional Jupyter kernel for execution. The bridge to the
-- kernel runs in a dedicated venv so it doesn't depend on the system Python.

local venv_python = vim.fn.stdpath("data") .. "/ipynb-venv/bin/python"

-- Neovim's built-in filetype detection labels .ipynb as json before lazy.nvim
-- can load this plugin, so register the real filetype explicitly.
vim.filetype.add({ extension = { ipynb = "ipynb" } })

return {
  "ajbucci/ipynb.nvim",
  -- Must load at startup so BufReadCmd is registered before an .ipynb file is read.
  lazy = false,
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "neovim/nvim-lspconfig",
  },
  opts = {
    kernel = {
      python_path = venv_python,
    },
  },
}
