-- Point pyright at the project's .venv (as uv creates it) when one exists at the
-- project root, so imports resolve without activating the venv or starting
-- Neovim through `uv run`.

local function venv_python(root)
  if not root then
    return nil
  end
  local py = root .. "/.venv/bin/python"
  if vim.uv.fs_stat(py) then
    return py
  end
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {
        before_init = function(_, config)
          local py = venv_python(config.root_dir)
          if py then
            config.settings = config.settings or {}
            config.settings.python = vim.tbl_deep_extend("force", config.settings.python or {}, { pythonPath = py })
          end
        end,
      },
    },
  },
}
