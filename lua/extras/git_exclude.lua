-- Keep files Neovim writes into a project (.lazy.lua) out of git.
-- They are listed in the repository's info/exclude (shared by all its worktrees), which is local to this clone
-- and never committed, so the project's own .gitignore stays untouched.

local M = {}

function M.exclude(dir, names)
  local out = vim.fn.systemlist({
    "git",
    "-C",
    dir,
    "rev-parse",
    "--path-format=absolute",
    "--git-path",
    "info/exclude",
    "--show-prefix",
  })
  if vim.v.shell_error ~= 0 or not out[1] or out[1] == "" then
    return -- not inside a git repository
  end
  local prefix = out[2] or ""
  local path = out[1]
  vim.fn.mkdir(vim.fs.dirname(path), "p")

  local existing = {}
  if vim.fn.filereadable(path) == 1 then
    for _, line in ipairs(vim.fn.readfile(path)) do
      existing[line] = true
    end
  end

  local add = {}
  for _, name in ipairs(names) do
    local line = "/" .. prefix .. name
    if not existing[line] then
      table.insert(add, line)
    end
  end
  if #add > 0 then
    vim.fn.writefile(add, path, "a")
  end
end

return M
