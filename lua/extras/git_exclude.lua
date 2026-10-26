-- Keep files Neovim writes into a project (.lazy.lua and its trust marker) out of git.
-- They are listed in the repository's .git/info/exclude, which is local to this clone
-- and never committed, so the project's own .gitignore stays untouched.

local M = {}

function M.exclude(dir, names)
  local out = vim.fn.systemlist({ "git", "-C", dir, "rev-parse", "--absolute-git-dir", "--show-prefix" })
  if vim.v.shell_error ~= 0 or not out[1] or out[1] == "" then
    return -- not inside a git repository
  end
  local prefix = out[2] or ""
  local info = out[1] .. "/info"
  vim.fn.mkdir(info, "p")
  local path = info .. "/exclude"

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
