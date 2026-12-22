local nmap = require("crackcomm.common.keymap").nmap
local vmap = require("crackcomm.common.keymap").vmap

local builtin = require("telescope.builtin")
local custom = require("crackcomm.telescope.custom")

local function in_jj_repo()
  if vim.fn.executable("jj") ~= 1 then
    return false
  end

  return vim.system({ "jj", "root" }, { text = true }):wait().code == 0
end

local function vcs_picker(jj_picker, git_picker)
  return function()
    if in_jj_repo() then
      return jj_picker()
    end
    return git_picker()
  end
end

local function jj_file_log()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    vim.notify("JJ file history requires a named buffer.", vim.log.levels.WARN)
    return
  end

  local root = require("crackcomm.jj.common").jj_root()
  local relative_path = vim.fs.relpath(root, file)
  if not relative_path then
    vim.notify("Current buffer is outside of the JJ repository.", vim.log.levels.ERROR)
    return
  end

  require("crackcomm.jj.log")({ rev = "::@", file = relative_path })
end

-- telescope builtins
nmap({ "<space>tt", builtin.builtin, { silent = true, desc = "telescope: [t]elescope" } })
nmap({ "<space>tr", builtin.resume, { silent = true, desc = "telescope: [r]esume" } })

-- [h]ome
nmap({
  "<space>hf",
  function()
    custom.browse_files({
      path = vim.fn.expand("~/x"),
      depth = 1,
      hide_parent_dir = true,
      initial_mode = "normal",
    })
  end,
  "telescope: [h]ome [f]iles",
})

-- [w]orkspace (cwd)
nmap({ "<space>wf", builtin.find_files, "telescope: [w]orkspace [f]iles" })
nmap({ "<space>wg", builtin.live_grep, "telescope: [w]orkspace [g]rep" })
nmap({
  "<space>wd",
  function()
    custom.browse_files({
      depth = 1,
      files = true,
    })
  end,
  "telescope: [w]orkspace [d]irectories",
})

-- [b]uffers
nmap({
  "<space>bg",
  function()
    builtin.current_buffer_fuzzy_find({ reverse = false })
  end,
  "telescope: [b]uffer [g]rep",
})
nmap({
  "<space>bb",
  function()
    builtin.buffers({ initial_mode = "normal" })
  end,
  "telescope: [b]uffers",
})

-- current [f]ile
nmap({
  "<space>fg",
  function()
    builtin.live_grep({ cwd = vim.fn.expand("%:p:h") })
  end,
  "telescope: current [f]ile directory [g]rep",
})
nmap({
  "<space>ff",
  function()
    custom.browse_files({
      path = vim.fn.expand("%:p:h"),
      prompt_path = true,
    })
  end,
  "telescope: current [f]ile directory [f]ile browser",
})

nmap({ "<space>of", custom.oldfiles, "telescope: [o]ld [f]iles" })

-- [g]it
nmap({
  "<space>gs",
  vcs_picker(function()
    return require("telescope").extensions.jj.diff()
  end, builtin.git_status),
  "telescope: [g]it [s]tatus",
})
nmap({
  "<space>gf",
  vcs_picker(function()
    return require("telescope").extensions.jj.files()
  end, builtin.git_files),
  "telescope: [g]it [f]iles",
})
nmap({
  "<space>gl",
  vcs_picker(function()
    return require("crackcomm.jj.log")()
  end, builtin.git_commits),
  "telescope: [g]it [l]og",
})
nmap({ "<space>gc", vcs_picker(jj_file_log, builtin.git_bcommits), "telescope: [g]it [c]ommits" })
vmap({ "<space>gc", vcs_picker(jj_file_log, builtin.git_bcommits_range), "telescope: [g]it [c]ommits" })

-- [f][r]ecency
nmap({ "<space>fr", custom.frecency, "telescope: [f]recency" })

-- [t]elescope [y]anks
nmap({ "<space>ty", builtin.registers, "telescope: [t]elescope [y]anks (registers)" })

-- [l]sp [c]lients
nmap({
  "<space>lc",
  function()
    R("crackcomm.lsp.telescope.lsp_clients")()
  end,
  "telescope: [l]sp [c]lients",
})
