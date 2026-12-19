local override = require("crackcomm.lsp.override")

return {
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = {
    "javascript",
    "javascriptreact",
    "javascript.jsx",
    "typescript",
    "typescriptreact",
    "typescript.tsx",
  },

  on_attach = function(client, bufnr)
    override.on_attach(client, bufnr)
  end,
}
