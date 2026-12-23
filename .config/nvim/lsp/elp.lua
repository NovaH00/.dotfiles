---@brief
---
--- https://whatsapp.github.io/erlang-language-platform
---
--- ELP integrates Erlang into modern IDEs via the language server protocol and was
--- inspired by rust-analyzer.

---@type vim.lsp.Config
return {
  cmd = { 'elp', 'server' },
  filetypes = { 'erlang' },
  root_markers = { 'rebar.config', 'erlang.mk', '.git' },
  handlers = {
    ['window/showMessage'] = function(_, result, ctx)
      -- Ignore the startup version banner, but still allow warnings/errors
      if result and result.message and result.message:match('^ELP version:') then
        return
      end
      vim.lsp.handlers['window/showMessage'](nil, result, ctx)
    end,
  },
}
