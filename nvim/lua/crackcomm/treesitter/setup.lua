local ts = require("nvim-treesitter")

ts.setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
  indent = { enable = true },
})

-- Install parsers in background.
ts.install({
  "c",
  "cpp",
  "lua",
  "vim",
  "vimdoc",
  "query",
  "go",
  "python",
  "javascript",
  "typescript",
  "rust",
  "nix",
})

vim.treesitter.language.register("python", { "py", "pyi", "pyx", "pxd", "pxi", "bzl" })

-- TODO: tsx
vim.treesitter.language.register("typescript", { "ts", "typescriptreact" })

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    pcall(vim.treesitter.start, args.buf)
  end,
})
