return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- 1. Use the new native Neovim 0.11 API to enable Pyright
      if vim.lsp.config then
        vim.lsp.config("pyright", {})
      else
        -- Fallback fallback for older versions just in case
        require("lspconfig").pyright.setup({})
      end

      -- 2. Style your diagnostic messages beautifully
      vim.diagnostic.config({
        virtual_text = {
          spacing = 2,
          source = "if_many",
          prefix = "●",
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },
}
