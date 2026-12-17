-- :SetupWeb, :SetupUnity and :SetupObsidian write a .lazy.lua with extra plugins for the
-- current project. Neovim asks whether to trust the file the next time it starts there.

local root_markers = {
  ".lazy.lua",
  ".git",
  ".hg",
  ".svn",
  "ProjectSettings",
  "package.json",
  "pyproject.toml",
  "CMakeLists.txt",
  "compile_commands.json",
  "Makefile",
  "Cargo.toml",
  "go.mod",
}

local function get_project_root()
  local path = vim.api.nvim_buf_get_name(0)
  if path == "" then
    path = vim.fn.getcwd()
  end
  -- vim.fs.root is available in Nvim 0.10+
  if vim.fs and vim.fs.root then
    return vim.fs.root(path, root_markers) or vim.fn.getcwd()
  end
  return vim.fn.getcwd()
end

local function write_profile(profile_name, content)
  local root = get_project_root()
  local path = root .. "/.lazy.lua"

  if vim.fn.filereadable(path) == 1 then
    if vim.fn.confirm("Overwrite existing .lazy.lua?", "&Yes\n&No", 2) ~= 1 then
      return
    end
  end

  local f = io.open(path, "w")
  if f then
    f:write(content)
    f:close()

    require("extras.git_exclude").exclude(root, { ".lazy.lua" })

    vim.notify("Setup " .. profile_name .. " profile. Restart Neovim and choose allow when asked.", vim.log.levels.INFO)
  else
    vim.notify("Failed to write config. Check permissions.", vim.log.levels.ERROR)
  end
end

-- ==========================================
-- PROFILES
-- ==========================================

local profiles = {}

profiles.Web = [[
return {
  { import = "lazyvim.plugins.extras.lang.typescript" },
  { import = "lazyvim.plugins.extras.lang.tailwind" },
  { import = "lazyvim.plugins.extras.lang.json" },
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { vtsls = {} } },
  },
}
]]

profiles.Unity = [[
return {
  { import = "lazyvim.plugins.extras.lang.dotnet" },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, { "c_sharp", "json", "xml" })
      
      vim.filetype.add({
        extension = {
          asmdef = "json", asmref = "json", 
          unity = "yaml", prefab = "yaml", asset = "yaml", meta = "yaml",
          shader = "hlsl", cginc = "hlsl",
        },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          enable_editorconfig_support = true,
          enable_roslyn_analyzers = true,
          organize_imports_on_format = true,
        },
      },
    },
  },
}
]]

profiles.Obsidian = [[
return {
  { import = "lazyvim.plugins.extras.lang.typescript" },
  { import = "lazyvim.plugins.extras.lang.json" },
  { import = "lazyvim.plugins.extras.lang.markdown" },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          -- This ensures it uses the Obsidian types from your node_modules
          -- rather than the generic VSCode ones.
          autoUseWorkspaceTsdk = true,
          settings = {
            typescript = {
              suggest = {
                completeFunctionCalls = true,
                includeCompletionsForModuleExports = true,
              },
            },
          },
        },
        -- Keep the schema fix for manifest.json
        jsonls = {
          settings = {
            json = {
              schemas = {
                {
                  fileMatch = { "manifest.json" },
                  url = "http://json-schema.org/draft-07/schema#",
                },
              },
            },
          },
        },
      },
    },
  },
}
]]

-- ==========================================
-- COMMANDS
-- ==========================================

for name, content in pairs(profiles) do
  vim.api.nvim_create_user_command("Setup" .. name, function()
    write_profile(name, content)
  end, {})
end

return {}
