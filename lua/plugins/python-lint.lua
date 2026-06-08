return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    -- 1. Map the linters to Python files
    lint.linters_by_ft = {
      python = { "flake8", "mypy" },
    }

    -- 2. Dynamically resolve the absolute home path (/home/t)
    local home = os.getenv("HOME")
    
    lint.linters.flake8.cmd = home .. "/.local/bin/flake8"
    lint.linters.mypy.cmd = home .. "/.local/bin/mypy"
    lint.linters.mypy.prepend_args = { "--strict" }

    -- 3. Automate execution on specific buffer events
    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
      group = lint_augroup,
      callback = function()
        lint.try_lint()
      end,
    })
  end,
}
