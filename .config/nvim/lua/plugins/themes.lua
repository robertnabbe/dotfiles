return {
  {
    "robertnabbe/ijzel.nvim",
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
  { "nyoom-engineering/oxocarbon.nvim" },
}
