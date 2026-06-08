return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        ops = {
			highlight = {
                    enable = true,
                },
            }
    },
}
