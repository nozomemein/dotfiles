---@type LazySpec
return {
  { "qnighy/lalrpop.vim", ft = "lalrpop" },

  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    -- The prebuilt server binary is x86_64 only and this Mac has no Rosetta,
    -- so install the node dependencies instead (npm comes with node via asdf).
    build = "cd app && npm install --no-audit --no-fund",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
  },

  {
    "blackhat-7/vellum.nvim",
    ft = "markdown",
    opts = {},
    config = function(_, opts)
      -- Rex supports Kitty graphics. This works around Vellum's terminal allowlist.
      -- Remove this override when Vellum recognizes Rex.
      if vim.env.TERM_PROGRAM == "rex" and not vim.env.TMUX and vim.api.nvim_ui_send then
        local image = require("vellum.image")
        local reset = image.reset
        image.reset = function()
          reset()
          image.supported = true
        end
        image.supported = true
      end
      require("vellum").setup(opts)
    end,
  },
}
