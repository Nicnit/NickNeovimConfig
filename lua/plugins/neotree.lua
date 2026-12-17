return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  -- loads at startup so `nvim <folder>` opens it
  lazy = false,
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorer NeoTree" },
  },
  opts = {
    window = {
      position = "left",
      width = 30,
    },
    filesystem = {
      hijack_netrw_behavior = "open_default",
      use_libuv_file_watcher = true,
    },
  },
}
