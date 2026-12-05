return {
  "MeanderingProgrammer/render-markdown.nvim",
  opts = {
    heading = {
      enabled = true,
      icons = { "⏮", "⏯", "⏰", "⏱", "⏳", "⏴" },
      backgrounds = {
        "Normal",
        "Normal",
        "Normal",
        "Normal",
        "Normal",
        "Normal",
      },
    },
    file_types = { "markdown", "md" },
  },
  config = function(_, opts)
    require("render-markdown").setup(opts)

    -- FORCE ACTIVATE for markdown buffers
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "FileType" }, {
      pattern = { "*.md", "*.markdown", "markdown" },
      callback = function()
        vim.cmd("RenderMarkdown enable")
      end,
    })

    -- Also activate immediately if current buffer is markdown
    if vim.bo.filetype == "markdown" then
      vim.cmd("RenderMarkdown enable")
    end

    -- FORCE OVERRIDE Treesitter's punctuation highlighting
    vim.api.nvim_set_hl(0, "@punctuation.special.markdown", { fg = "#FFB86C", bold = true })

    -- Custom colors for all heading levels
    vim.api.nvim_set_hl(0, "RenderMarkdownH1", { fg = "#FFB86C", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownH2", { fg = "#50FA78", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownH3", { fg = "#8BE9FD", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownH4", { fg = "#FF7C6C", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownH5", { fg = "#BD95F9", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownH6", { fg = "#1FA8C0", bold = true })

    -- Also set Treesitter heading highlights
    vim.api.nvim_set_hl(0, "@markup.heading.1", { fg = "#FFB86C", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.2", { fg = "#50FA78", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.3", { fg = "#8BE9FD", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.4", { fg = "#FF7C6C", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.5", { fg = "#BD95F9", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.6", { fg = "#1FA8C0", bold = true })

    -- Also set native markdown highlights
    vim.api.nvim_set_hl(0, "markdownH1", { fg = "#FFB86C", bold = true })
    vim.api.nvim_set_hl(0, "markdownH2", { fg = "#50FA78", bold = true })
    vim.api.nvim_set_hl(0, "markdownH3", { fg = "#8BE9FD", bold = true })
    vim.api.nvim_set_hl(0, "markdownH4", { fg = "#FF7C6C", bold = true })
    vim.api.nvim_set_hl(0, "markdownH5", { fg = "#BD95F9", bold = true })
    vim.api.nvim_set_hl(0, "markdownH6", { fg = "#1FA8C0", bold = true })

    vim.api.nvim_set_hl(0, "Title", { fg = "#FFB86C", bold = true })
  end,
}
