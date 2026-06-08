return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons", -- Gorgeous icons for files and directories
  },
  config = function()
    -- 1. Initialize nvim-tree with modern UI defaults
    require("nvim-tree").setup({
      sort_by = "case_sensitive",
      view = {
        width = 30, -- The width of the sidebar window
        side = "left", -- Snap the file tree to the left side
      },
      renderer = {
        group_empty = true, -- Collapses empty nested folders to save space
      },
      filters = {
        dotfiles = false, -- Set to true if you want to hide files starting with a dot (.)
      },
    })

    -- 2. Map 'Space + e' to toggle the file explorer sidebar smoothly
    vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { 
      silent = true, 
      desc = "Toggle File Explorer Sidebar" 
    })
  end,
}
