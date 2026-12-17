-- Vault location differs per machine: the first folder that exists is used.
-- On a machine with none of them the plugin stays off.
local vault = vim.iter({ "~/NN-Vault/NN Vault", "~/Downloads/NN VaultP/NN Vault" }):find(function(dir)
  return vim.fn.isdirectory(vim.fn.expand(dir)) == 1
end)

return {
  "epwalsh/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",
  cond = vault ~= nil,
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    workspaces = {
      { name = "personal", path = vault },
    },
    disable_frontmatter = true, -- otherwise saving a note adds id/aliases/tags to the top of it
    -- Map 'Enter' to follow links only in markdown files
    mappings = {
      ["<cr>"] = {
        action = function()
          return require("obsidian").util.smart_action()
        end,
        opts = { buffer = true, expr = true },
      },
    },
  },
}
