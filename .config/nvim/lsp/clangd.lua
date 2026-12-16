---@type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = { "clangd", "--background-index" }
    local search_root = config.root_dir or vim.fn.getcwd()
    local found = vim.fs.find("compile_commands.json", {
      path = search_root,
      type = "file",
      limit = 1,
    })
    if found[1] then
      table.insert(cmd, "--compile-commands-dir=" .. vim.fs.dirname(found[1]))
    end
    return vim.lsp.rpc.start(cmd, dispatchers, {
      cwd = config.cmd_cwd,
      env = config.cmd_env,
      detached = config.detached,
    })
  end,
  filetypes = { "c", "cpp", "cuda" },
  root_markers = {
    "platformio.ini",
    ".git",
    ".clangd",
    "compile_commands.json",
  },
}
