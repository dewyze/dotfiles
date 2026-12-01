return {
  "lewis6991/gitsigns.nvim",
  version = "*",
  cmd = { "ToggleChanges", "ToggleMasterBase" },
  keys = {
    { "<leader>gdd", "<cmd>ToggleChanges<cr>", desc = "git: diff toggle" },
    { "<leader>gdm", "<cmd>ToggleMasterBase<cr>", desc = "git: diff against master toggle" },
  },
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signcolumn = false,
    linehl = false,
    word_diff = false,
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")

      local function step(direction, key)
        if vim.wo.diff then
          vim.cmd.normal({ key, bang = true })
        else
          gitsigns.nav_hunk(direction, { target = "all" })
        end
      end

      vim.keymap.set("n", "]c", function()
        step("next", "]c")
      end, { buffer = bufnr, desc = "step: next change" })
      vim.keymap.set("n", "[c", function()
        step("prev", "[c")
      end, { buffer = bufnr, desc = "step: previous change" })
      vim.keymap.set("n", "<C-s><C-d>", gitsigns.preview_hunk,
        { buffer = bufnr, desc = "show: change diff" })
    end,
  },
  config = function(_, opts)
    local gitsigns = require("gitsigns")
    gitsigns.setup(opts)

    vim.api.nvim_create_user_command("ToggleChanges", function()
      local enabled = gitsigns.toggle_signs()
      gitsigns.toggle_word_diff(enabled)
    end, { desc = "Toggle Git change highlighting" })

    -- The merge base, so the diff matches what the PR shows on GitHub.
    local master_base = "origin/master...HEAD"

    vim.api.nvim_create_user_command("ToggleMasterBase", function()
      if require("gitsigns.config").config.base == master_base then
        gitsigns.reset_base(true)
      else
        gitsigns.change_base(master_base, true)
        gitsigns.toggle_signs(true)
        gitsigns.toggle_word_diff(true)
      end
    end, { desc = "Toggle diffing against master" })
  end,
}
