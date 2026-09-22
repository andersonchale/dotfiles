return {
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = function(bufnr)
        if vim.bo[bufnr].buftype ~= "" then
          return
        end
        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    },
  },
}
