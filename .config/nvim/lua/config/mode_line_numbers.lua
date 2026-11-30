---@param name string
---@return vim.api.keyset.highlight
local function read_line_number_highlight(name)
  -- Resolved highlights can be passed back to nvim_set_hl.
  return vim.api.nvim_get_hl(0, { name = name, link = false }) --[[@as vim.api.keyset.highlight]]
end

local default_line = read_line_number_highlight("LineNr")
local default_cursor = read_line_number_highlight("CursorLineNr")

---@param mode string
local function get_mode_color(mode)
  local section = ({ i = "insert", v = "visual", V = "visual", ["\22"] = "visual" })[mode]
  if section then
    return vim.api.nvim_get_hl(0, { name = "lualine_a_" .. section, link = false, create = false })
  end
end

---@param mode string
local function set_line_number_colors(mode)
  local accent = get_mode_color(mode)
  local line = vim.deepcopy(default_line)
  local cursor = vim.deepcopy(default_cursor)
  if accent and (accent.bg or accent.ctermbg) then
    line.fg = accent.bg or line.fg
    line.ctermfg = accent.ctermbg or line.ctermfg
    cursor.fg = accent.bg or cursor.fg
    cursor.ctermfg = accent.ctermbg or cursor.ctermfg
    cursor.bold = true
  end
  vim.api.nvim_set_hl(0, "LineNr", line)
  vim.api.nvim_set_hl(0, "CursorLineNr", cursor)
end

local group = vim.api.nvim_create_augroup("ModeLineNumbers", { clear = true })

vim.api.nvim_create_autocmd("ModeChanged", {
  group = group,
  callback = function()
    set_line_number_colors(vim.api.nvim_get_mode().mode:sub(1, 1))
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = function()
    default_line = read_line_number_highlight("LineNr")
    default_cursor = read_line_number_highlight("CursorLineNr")

    -- Lualine refreshes its own mode highlights on ColorScheme.
    vim.schedule(function()
      set_line_number_colors(vim.fn.mode())
    end)
  end,
})
