local checkout = vim.fn.expand("~/Code/ijzel")

return {
  {
    "robertnabbe/ijzel.nvim",
    dir = vim.fn.isdirectory(checkout) == 1 and checkout or nil,
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("ijzel")
    end,
  },
  { "Mofiqul/dracula.nvim" },
  { "rose-pine/neovim" },
  { "EdenEast/nightfox.nvim" },
  { "scottmckendry/cyberdream.nvim" },
  {
    "nyoom-engineering/oxocarbon.nvim",
    config = function()
      vim.opt.background = "dark"
    end,
  },
}
