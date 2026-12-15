vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.background = "dark"
vim.o.termguicolors = true
vim.o.laststatus = 2
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.splitright = true
vim.o.splitbelow = true

vim.keymap.set("n", "<C-w>h", "<cmd>wincmd h<cr>", { desc = "Go to left window" })
vim.keymap.set("n", "<C-w>j", "<cmd>wincmd j<cr>", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-w>k", "<cmd>wincmd k<cr>", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-w>l", "<cmd>wincmd l<cr>", { desc = "Go to right window" })

vim.diagnostic.config({
  virtual_text = { spacing = 2, source = "always" },
  float = { border = "rounded", source = true },
  severity_sort = true,
  signs = true,
  underline = true,
  update_in_insert = false,
})
vim.lsp.set_log_level("debug")

vim.cmd("syntax enable")
vim.cmd.colorscheme("idletoes")

local treesitter_ok, treesitter = pcall(require, "nvim-treesitter.configs")
if treesitter_ok then
  treesitter.setup({
    ensure_installed = {
      "c", "cpp", "c_sharp", "python", "javascript", "typescript", "tsx",
      "bash", "lua", "vim", "vimdoc", "markdown", "markdown_inline",
      "json", "jsonc", "yaml", "toml", "html", "css", "scss",
      "rust", "go", "java", "kotlin", "ruby", "php", "sql",
      "cmake", "make", "dockerfile", "gitcommit", "gitignore",
      "regex", "xml",
    },
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
    },
  })
end

local sl_colors = {
  bg = "#323232",
  bg_dark = "#292929",
  bg_soft = "#3c3c3c",
  fg = "#ffffff",
  fg_soft = "#eeeeec",
  muted = "#a0a0a0",
  dim = "#8f8f8f",
  blue = "#4099ff",
  green = "#7fe173",
  yellow = "#ffc66d",
  magenta = "#f680ff",
  red = "#d25252",
  cyan = "#bed6ff",
}

local function apply_statusline_highlights()
  local c = sl_colors
  local set = vim.api.nvim_set_hl
  local dark = c.bg_dark
  set(0, "SLModeNormal", { fg = dark, bg = c.blue, bold = true })
  set(0, "SLModeInsert", { fg = dark, bg = c.green, bold = true })
  set(0, "SLModeVisual", { fg = dark, bg = c.magenta, bold = true })
  set(0, "SLModeReplace", { fg = c.fg, bg = c.red, bold = true })
  set(0, "SLModeCommand", { fg = dark, bg = c.yellow, bold = true })
  set(0, "SLModeTerm", { fg = dark, bg = c.cyan, bold = true })
  set(0, "SLFile", { fg = c.fg_soft, bg = c.bg_soft })
  set(0, "SLModified", { fg = c.yellow, bg = c.bg_soft, bold = true })
  set(0, "SLRight", { fg = c.muted, bg = dark })
  set(0, "SLRightStrong", { fg = c.fg_soft, bg = dark, bold = true })
  set(0, "SLDiagError", { fg = c.red, bg = dark, bold = true })
  set(0, "SLDiagWarn", { fg = c.yellow, bg = dark })
  set(0, "SLDiagInfo", { fg = c.cyan, bg = dark })
  set(0, "SLDiagHint", { fg = c.green, bg = dark })
  set(0, "SLModeNC", { fg = c.dim, bg = c.bg_soft, bold = true })
  set(0, "SLRightNC", { fg = c.dim, bg = c.bg })
end

apply_statusline_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_statusline_highlights })

local sl_modes = {
  n = { "NORMAL", "SLModeNormal" },
  i = { "INSERT", "SLModeInsert" },
  v = { "VISUAL", "SLModeVisual" },
  V = { "V-LINE", "SLModeVisual" },
  ["\22"] = { "V-BLOCK", "SLModeVisual" },
  s = { "SELECT", "SLModeVisual" },
  S = { "S-LINE", "SLModeVisual" },
  R = { "REPLACE", "SLModeReplace" },
  r = { "REPLACE", "SLModeReplace" },
  c = { "COMMAND", "SLModeCommand" },
  t = { "TERM", "SLModeTerm" },
}

local function sl_seg(group, text)
  return "%#" .. group .. "#" .. text
end

local function sl_escape(name)
  return (name:gsub("%%", "%%%%"))
end

function _G.Statusline()
  local wid = vim.g.statusline_winid
  local is_active = wid == vim.api.nvim_get_current_win()

  if not is_active then
    local name = "[No Name]"
    local pos = { 1, 0 }
    if wid and vim.api.nvim_win_is_valid(wid) then
      local buf = vim.api.nvim_win_get_buf(wid)
      local n = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t")
      if n ~= "" then
        name = n
      end
      pos = vim.api.nvim_win_get_cursor(wid)
    end
    return sl_seg("SLModeNC", " " .. sl_escape(name) .. " ")
      .. "%="
      .. sl_seg("SLRightNC", " " .. pos[1] .. ":" .. (pos[2] + 1) .. " ")
  end

  local mode = vim.api.nvim_get_mode().mode
  local info = sl_modes[mode:sub(1, 1)] or sl_modes.n
  local mode_name, mode_hl = info[1], info[2]

  local name = vim.fn.expand("%:t")
  if name == "" then
    name = "[No Name]"
  end

  local left = sl_seg(mode_hl, "  " .. mode_name .. "  ")
    .. sl_seg("SLFile", "  " .. sl_escape(name) .. " ")

  local flags = ""
  if vim.bo.modified then
    flags = flags .. "+"
  end
  if vim.bo.readonly then
    flags = flags .. " RO"
  end
  if flags ~= "" then
    left = left .. sl_seg("SLModified", flags .. " ")
  end

  local right = ""
  local counts = vim.diagnostic.count(0) or {}
  local diags = {
    { 1, "E", "SLDiagError" },
    { 2, "W", "SLDiagWarn" },
    { 3, "I", "SLDiagInfo" },
    { 4, "H", "SLDiagHint" },
  }
  for _, d in ipairs(diags) do
    local n = counts[d[1]]
    if n and n > 0 then
      right = right .. sl_seg(d[3], " " .. d[2] .. n .. " ")
    end
  end

  local ft = vim.bo.filetype
  if ft ~= "" then
    right = right .. sl_seg("SLRight", " " .. ft .. " ")
  end

  local cur = vim.api.nvim_win_get_cursor(0)
  local lnum = math.max(cur[1], 1)
  local col = cur[2] + 1
  local total = vim.api.nvim_buf_line_count(0)
  local pct = total > 0 and math.floor(lnum * 100 / total) or 0

  right = right
    .. sl_seg("SLRightStrong", " " .. lnum .. ":" .. col .. " ")
    .. sl_seg(mode_hl, " " .. pct .. "%% ")

  return left .. "%=" .. right
end

vim.o.statusline = "%!v:lua.Statusline()"

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
      require("nvim-tree").setup({
        view = { width = 32, side = "left" },
        renderer = {
          group_empty = true,
          indent_markers = { enable = true },
          icons = {
            show = { file = false, folder = false, folder_arrow = true, git = false },
            glyphs = {
              modified = "*",
              folder = {
                arrow_closed = ">",
                arrow_open = "v",
                default = "",
                open = "",
                empty = "",
                empty_open = "",
                symlink = "",
                symlink_open = "",
              },
            },
          },
        },
        filters = { dotfiles = false },
      })
      vim.keymap.set("n", "<C-t>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
      vim.keymap.set("n", "<leader>o", "<cmd>NvimTreeFocus<CR>", { desc = "Focus file tree" })
    end,
  },
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "clangd" },
        automatic_enable = false,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--log=verbose",
          "--pretty",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
        },
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
        root_markers = {
          "compile_commands.json", "compile_flags.txt",
          "CMakeLists.txt", "Makefile", ".git",
        },
      })
      vim.lsp.enable("clangd")

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
          end
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("gy", vim.lsp.buf.type_definition, "Go to type definition")
          map("gr", vim.lsp.buf.references, "Go to references")
          map("K", vim.lsp.buf.hover, "Hover documentation")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
          map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
          map("<leader>ld", vim.diagnostic.open_float, "Show diagnostic message")
          map("<leader>ll", function()
            vim.cmd.edit(vim.lsp.get_log_path())
          end, "Open LSP log")
        end,
      })
    end,
  },
})
