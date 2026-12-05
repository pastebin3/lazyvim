return {
  "nosduco/remote-sshfs.nvim",
  dependencies = {
    "folke/snacks.nvim",
    "nvim-lua/plenary.nvim",
  },
  keys = {
    {
      "<leader>fs",
      "<cmd>RemoteSSHFSConnect<cr>",
      desc = "SSHFS: Connect",
    },
    {
      "<leader>fe",
      function()
        Snacks.picker.files({
          cwd = vim.fn.expand("~/.sshfs/docker"),
        })
      end,
      desc = "SSHFS: Browse docker",
    },
  },
  opts = {
    ui = {
      picker = "snacks",
    },
  },
}
